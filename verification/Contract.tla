---- MODULE Contract ----
\* sync: 3740c5a40b74017b6a34dfc57a09ed4bed26c321
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3740c5a
\* anchor accepted: verification/model.k:5@3740c5a
\* anchor post: verification/model.k:5@3740c5a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3740c5a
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
