/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Open

/-!
# The tree of left cosets

Order the cosets on successive levels by reverse inclusion. The tree has
countable levels, and each point gives a cofinal branch. The normal subgroup
common to all levels has index equal to the number of branches so obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open DowkerAlephTwo (Omega1 mk_omega1)
open ThinTrees SetTheory OrderDual

variable {G : Type} [Group G] (N : Omega1 → Subgroup G)

private abbrev Node := {p : Omega1 × (Set G)ᵒᵈ // ∃ x, coset (N p.1) x = ofDual p.2}

private def level (p : Node N) : Omega1 := p.val.1

private def pt (i : Omega1) (x : G) : Node N := ⟨(i, toDual (coset (N i) x)), x, rfl⟩

private theorem exists_pt (t : Node N) : ∃ x, t = pt N (level N t) x := by
  obtain ⟨x, hx⟩ := t.property
  exact ⟨x, Subtype.ext (Prod.ext rfl (congrArg toDual hx.symm))⟩

private theorem pt_eq (i : Omega1) (x y : G) : pt N i x = pt N i y ↔ x⁻¹ * y ∈ N i := by
  rw [← coset_eq]
  exact ⟨fun h ↦ congrArg (fun t : Node N ↦ ofDual t.val.2) h,
    fun h ↦ Subtype.ext (Prod.ext rfl (congrArg toDual h))⟩

private theorem pt_le (hN : Antitone N) {i j : Omega1} (hij : i ≤ j) (x : G) :
    pt N i x ≤ pt N j x := by
  exact ⟨hij, show coset (N j) x ⊆ coset (N i) x from fun _ h ↦ hN hij h⟩

private theorem ancestor (i j : Omega1) (x y : G) (h : pt N i x ≤ pt N j y) :
    pt N i x = pt N i y :=
  (pt_eq N i x y).mpr ((show coset (N j) y ⊆ coset (N i) x from h.2)
    (mem_coset (N j) y))

private theorem tree (hN : Antitone N) (hc : #(Node N) ≤ ℵ₁) :
    IsThinTree (level N) := by
  refine ⟨?_, ?_, ?_, bounded, fun _ ↦ (mk_set_le _).trans hc⟩
  · intro s t h
    refine lt_of_le_of_ne h.le.1 fun he ↦ h.ne ?_
    obtain ⟨x, hs⟩ := exists_pt N s
    obtain ⟨y, ht⟩ := exists_pt N t
    rw [he] at hs
    exact hs.trans ((ancestor N _ _ _ _ (hs ▸ ht ▸ h.le)).trans ht.symm)
  · intro t i hi
    obtain ⟨x, hx⟩ := exists_pt N t
    exact ⟨pt N i x, (pt_le N hN hi x).trans_eq hx.symm, rfl⟩
  · intro s r t hs hr
    obtain ⟨x, hx⟩ := exists_pt N s
    obtain ⟨y, hy⟩ := exists_pt N r
    obtain ⟨z, hz⟩ := exists_pt N t
    have h1 := hx.trans (ancestor N _ _ _ _ (hx ▸ hz ▸ hs))
    have h2 := hy.trans (ancestor N _ _ _ _ (hy ▸ hz ▸ hr))
    rcases le_total (level N s) (level N r) with h | h
    · exact Or.inl (h1.trans_le ((pt_le N hN h z).trans_eq h2.symm))
    · exact Or.inr (h2.trans_le ((pt_le N hN h z).trans_eq h1.symm))

variable [TopologicalSpace G] [IsTopologicalGroup G] [LindelofSpace G]

private theorem size (ho : ∀ i, IsOpen (N i : Set G)) : #(Node N) ≤ ℵ₁ := by
  classical
  have reps (i) : ∃ f : ℕ → G, ∀ x, ∃ n, pt N i (f n) = pt N i x := by
    obtain ⟨S, hc, hs⟩ := transversal (N i) (ho i)
    obtain ⟨x, hx, -⟩ := hs 1
    obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨x, hx⟩
    refine ⟨f, fun y ↦ ?_⟩
    obtain ⟨z, hz, hzy⟩ := hs y
    rw [hf] at hz
    obtain ⟨n, rfl⟩ := hz
    exact ⟨n, (pt_eq N i _ y).mpr hzy⟩
  choose f hf using reps
  let e (p : Omega1 × ℕ) := pt N p.1 (f p.1 p.2)
  have he : Surjective e := by
    intro t
    obtain ⟨x, hx⟩ := exists_pt N t
    obtain ⟨n, hn⟩ := hf (level N t) x
    exact ⟨(level N t, n), hn.trans hx.symm⟩
  refine (mk_le_of_surjective he).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_omega1, mk_nat]
  exact (mul_le_mul' le_rfl aleph0_lt_aleph_one.le).trans_eq
    (mul_eq_self aleph0_lt_aleph_one.le)

/-- A closed normal subgroup of index `ℵ₁` in every nondiscrete Hausdorff Lindelöf
P-group, assuming the Proper Forcing Axiom. -/
theorem index (h : PFA) [T1Space G] (hP : IsPSpace G) (hd : ¬ DiscreteTopology G) :
    ∃ (H : Subgroup G) (Q : Type) (q : G → Q),
      H.Normal ∧ IsClosed (H : Set G) ∧ Surjective q ∧
      (∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) ∧ #Q = ℵ₁ := by
  classical
  obtain ⟨L, ho, hn, hL⟩ := decreasing hP hd
  have hl : Antitone L := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (hL j).le.trans (iInf₂_le i (show i ∈ Iio j from hlt))
  let H := ⨅ i, L i
  let b (x : G) (i : Omega1) := pt L i x
  let q := rangeFactorization b
  have eq (x y) : q x = q y ↔ x⁻¹ * y ∈ H := by
    rw [Subtype.ext_iff]
    change b x = b y ↔ _
    simp only [funext_iff, b, pt_eq, H, Subgroup.mem_iInf]
  refine ⟨H, range b, q, Subgroup.normal_iInf_normal hn, ?_, rangeFactorization_surjective,
    eq, le_antisymm ?_ ?_⟩
  · simp only [H, Subgroup.coe_iInf]
    exact isClosed_iInter fun i ↦ (L i).isClosed_of_isOpen (ho i)
  · have hs := size L ho
    refine branch_bound h (tree L hl hs) mk_omega1 hs Subtype.val Subtype.val_injective ?_
    rintro ⟨_, x, rfl⟩
    exact ⟨fun _ ↦ rfl, fun _ _ hij ↦ pt_le L hl hij x⟩
  · have points (i) : ∃ x : G, x ∈ (⨅ j ∈ Iio i, L j : Subgroup G) ∧ x ∉ L i :=
      (lt_iff_le_and_exists_mem_notMem.mp (hL i)).2
    choose x hx hx' using points
    have sep (i j) (hij : i < j) : q (x i) ≠ q (x j) := by
      intro he
      have hh : (x i)⁻¹ * x j ∈ L i := Subgroup.mem_iInf.mp ((eq _ _).mp he) i
      have hj : x j ∈ L i :=
        Subgroup.mem_iInf.mp (Subgroup.mem_iInf.mp (hx j) i) hij
      apply hx' i
      simpa [mul_assoc] using (L i).mul_mem hj ((L i).inv_mem hh)
    rw [← mk_omega1]
    exact mk_le_of_injective (f := q ∘ x) fun i j he ↦
      le_antisymm (le_of_not_gt fun h ↦ sep _ _ h he.symm) (le_of_not_gt fun h ↦ sep _ _ h he)

open ArhangelskiiTkachenkoGroups1

/-- TBE-OP-2345, the closed subgroup question. -/
theorem op2345 (h : PFA) :
    At448NonDiscreteLindelofPGroupClosedSubgroupIndexAlephOne := by
  intro G _ _ _ _ hd _ hP
  obtain ⟨H, Q, q, -, rest⟩ := index h hP hd
  exact ⟨H, Q, q, rest⟩

/-- TBE-OP-2782, the subgroup question. -/
theorem op2782 (h : PFA) :
    At448NonDiscreteLindelofPGroupSubgroupIndexAlephOne := by
  intro G _ _ ht h₂ hd hl hP
  obtain ⟨H, Q, q, -, rest⟩ := op2345 h G ht h₂ hd hl hP
  exact ⟨H, Q, q, rest⟩

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
