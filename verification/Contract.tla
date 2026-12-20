---- MODULE Contract ----
\* sync: b5b671d9db763645eaf76ced0e3b68991a97d7cf
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b5b671d
\* anchor accepted: verification/model.k:5@b5b671d
\* anchor post: verification/model.k:5@b5b671d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,10,12}
Observed == {2,3,4,5,6,7,8,10,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b5b671d
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
