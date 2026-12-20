---- MODULE Contract ----
\* sync: 3420f75b6c3331cf9afe900b42da49bec70bf5ab
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3420f75
\* anchor accepted: verification/model.k:5@3420f75
\* anchor post: verification/model.k:5@3420f75
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3420f75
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
