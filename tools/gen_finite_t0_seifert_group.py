"""Certify the braid presentation of the fundamental group of the 80-point order."""


import finite_t0_group_certificates as gc
import finite_t0_pi1_certificates as pi


FOOTER = """/-- The fundamental group of the archived order in braid generators. -/
noncomputable def presentation :
    FundamentalGroup sphere.Space (cellsTree.rootPoint cellsTree_check) ≃* braid.Group :=
  cellsPi1.trans toBraidEquiv

assert_standard_axioms presentation

end TopologyByExample.FinitePoset.SmallOrders.Seifert
"""
