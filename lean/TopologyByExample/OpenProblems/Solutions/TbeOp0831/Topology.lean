/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp0831.Coloring

/-!
# From a binary matrix to a pointwise function space

Take the distinct rows, with the subspace topology of the cube. A discrete family of
functions can be tested by finite tuples of rows. The matrix property for these tuples
bounds the size of the family. A single dense block then reduces the separation of
functions in its closure to countably many evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

private abbrev Row := Omega2 × ℕ × Omega1
private abbrev Cube := Omega2 → Bool
private abbrev Base := countableBasis ℝ

private theorem small_pseudocharacter {Y : Type} [TopologicalSpace Y]
    (h : ∀ y : Y, IsGδ ({y} : Set Y)) : topPseudocharacter Y ≤ ℵ₀ := by
  refine ciSup_le' fun y ↦ ?_
  obtain ⟨T, ho, hc, he⟩ := h y
  refine le_trans ?_ hc.le_aleph0
  exact csInf_le' ⟨T, ho, he.symm, rfl⟩

private theorem singleton_inter {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (h : topPseudocharacter Y ≤ ℵ₀) (y : Y) : IsGδ ({y} : Set Y) := by
  let S : Set Cardinal := {κ | ∃ T : Set (Set Y),
    (∀ U ∈ T, IsOpen U) ∧ ⋂₀ T = {y} ∧ #T = κ}
  have hn : S.Nonempty := by
    refine ⟨_, {U | IsOpen U ∧ y ∈ U}, fun _ hU ↦ hU.1, ?_, rfl⟩
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ mem_sInter.mpr fun U hU ↦ ?_⟩
    · by_contra hzy
      exact mem_sInter.mp hz {z}ᶜ ⟨isOpen_compl_singleton,
        mem_compl_singleton_iff.mpr (Ne.symm hzy)⟩ rfl
    · rw [mem_singleton_iff.mp hz]
      exact hU.2
  have hb : sInf S ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small y).trans h
  obtain ⟨T, ho, he, hc⟩ := csInf_mem hn
  exact ⟨T, ho, le_aleph0_iff_set_countable.mp (hc.trans_le hb), he.symm⟩

private theorem cyl {X : Set Cube} {p : X} {U : Set X} (ho : IsOpen U) (h : p ∈ U) :
    ∃ F : Finset Omega2, ∀ q : X, (∀ ξ ∈ F, q.val ξ = p.val ξ) → q ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, sub⟩ := isOpen_pi_iff.mp hV p.val h
  refine ⟨F, fun q hq ↦ sub (mem_pi.mpr fun ξ hξ ↦ ?_)⟩
  rw [hq ξ hξ]
  exact (hu ξ hξ).2

private theorem cp_cyl {X : Type} [TopologicalSpace X]
    {f : CpSpace X} {U : Set (CpSpace X)} (ho : IsOpen U) (h : f ∈ U) :
    ∃ F : Finset X, ∀ g : CpSpace X, (∀ x ∈ F, g.val x = f.val x) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, sub⟩ := isOpen_pi_iff.mp hV f.val h
  refine ⟨F, fun g hg ↦ sub (mem_pi.mpr fun x hx ↦ ?_)⟩
  rw [hg x hx]
  exact (hu x hx).2

private theorem dense_block (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ) (a : Omega2) :
    DenseRange (fun p : ℕ × Omega1 ↦ rangeFactorization x (a, p)) := by
  intro q
  refine mem_closure_iff.mpr fun U ho hq ↦ ?_
  obtain ⟨F, hF⟩ := cyl ho hq
  obtain ⟨n, i, hi⟩ := hd a F q.val
  exact ⟨_, hF (rangeFactorization x (a, n, i)) hi, ⟨(n, i), rfl⟩⟩

private theorem large_psi (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hz : ∀ S : Set Row, S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false) :
    ¬ topPseudocharacter (CpSpace (range x)) ≤ ℵ₀ := by
  classical
  intro h
  have : T1Space (CpSpace (range x)) := by unfold CpSpace; infer_instance
  let f : CpSpace (range x) := ⟨fun _ ↦ 0, continuous_const⟩
  obtain ⟨U, ho, hc, he⟩ := singleton_inter h f
  have hcyl (u : U) := cp_cyl (ho _ u.property)
    (mem_sInter.mp (he ▸ (mem_singleton f) : f ∈ ⋂₀ U) u.val u.property)
  choose F hF using hcyl
  have := hc.to_subtype
  choose rep hrep using (rangeFactorization_surjective (f := x))
  obtain ⟨ξ, hξ⟩ := hz _ ((countable_iUnion fun u : U ↦ (F u).countable_toSet).image rep)
  let bit : Bool → ℝ := fun b ↦ if b then 1 else 0
  let g : CpSpace (range x) :=
    ⟨fun q ↦ bit (q.val ξ), (continuous_of_discreteTopology (f := bit)).comp
      ((continuous_apply ξ).comp continuous_subtypeVal)⟩
  have hgf : g = f := by
    apply mem_singleton_iff.mp
    rw [he]
    refine mem_sInter.mpr fun u hu ↦ hF ⟨u, hu⟩ g fun q hq ↦ ?_
    have hzq := hξ _ (mem_image_of_mem rep (mem_iUnion.mpr ⟨⟨u, hu⟩, hq⟩))
    have eq : x (rep q) = q.val := congrArg Subtype.val (hrep q)
    change bit (q.val ξ) = 0
    rw [← eq, hzq]
    rfl
  obtain ⟨n, i, hi⟩ := hd (Classical.arbitrary Omega2) {ξ} (fun _ ↦ true)
  have heq := congrArg (fun k : CpSpace (range x) ↦ k.val
    (rangeFactorization x (Classical.arbitrary Omega2, n, i))) hgf
  change bit (x (Classical.arbitrary Omega2, n, i) ξ) = 0 at heq
  rw [hi ξ (Finset.mem_singleton_self _)] at heq
  exact one_ne_zero heq

/-! ## Bounding discrete families -/

private abbrev Pattern := Σ d : ℕ, Fin d → ↥Base

private theorem test_pattern {X : Type} [TopologicalSpace X] {D : Set (CpSpace X)}
    (hD : IsDiscrete D) (f : D) :
    ∃ (s : Pattern) (z : Fin s.1 → X),
      (∀ j, f.val.val (z j) ∈ (s.2 j).val) ∧
      ∀ g : D, (∀ j, g.val.val (z j) ∈ (s.2 j).val) → g = f := by
  classical
  obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hD f.val f.property
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  have hv : f.val.val ∈ V := (he.symm.subset (mem_singleton f.val)).1
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hV f.val.val hv
  have hh (q : ↥F) := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (hu q.val q.property).2 (hu q.val q.property).1
  choose v hb hmem hsmall using hh
  let e := F.equivFin
  refine ⟨⟨F.card, fun j ↦ ⟨v (e.symm j), hb _⟩⟩,
    fun j ↦ (e.symm j).val, fun j ↦ hmem _, fun g hg ↦ Subtype.ext ?_⟩
  apply mem_singleton_iff.mp
  rw [← he]
  refine ⟨hsub (mem_pi.mpr fun q hq ↦ ?_), g.property⟩
  apply hsmall ⟨q, hq⟩
  simpa only [Equiv.symm_apply_apply] using
    (show g.val.val (e.symm (e ⟨q, hq⟩)).val ∈ v (e.symm (e ⟨q, hq⟩)) from hg _)

private theorem small_discrete (x : Row → Cube)
    (hs : ∀ (d : ℕ) (z : Omega2 → Fin d → Row) (F : Omega2 → Finset Omega2),
      ∃ u t, u ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z u j) ξ = x (z t j) ξ)
    {D : Set (CpSpace (range x))} (hD : IsDiscrete D) : #D ≤ ℵ₁ := by
  classical
  by_contra! hc
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (mk_omega2.le.trans (Order.succ_le_iff.mpr hc))
  choose s z hz htest using fun a ↦ test_pattern hD (e a)
  have : Countable ↥Base := (countable_countableBasis ℝ).to_subtype
  have hcov : IsCofinal (⋃ b : Pattern, {a | s a = b}) :=
    fun a ↦ ⟨a, mem_iUnion.mpr ⟨s a, rfl⟩, le_rfl⟩
  obtain ⟨b, hb⟩ := isCofinal_of_isCofinal_iUnion hcov
    (mk_le_aleph0.trans_lt aleph0_lt_cof_omega2)
  obtain ⟨k⟩ := (Cardinal.le_def _ _).mp
    ((mk_omega2.trans cof_omega2.symm).le.trans (Order.cof_le hb))
  let g : Omega2 ↪ D := (k.trans (Function.Embedding.subtype _)).trans e
  have prepare (a : Omega2) :
      ∃ w : Fin b.1 → range x, (∀ j, (g a).val.val (w j) ∈ (b.2 j).val) ∧
        ∀ t : D, (∀ j, t.val.val (w j) ∈ (b.2 j).val) → t = g a := by
    have eq : s (k a).val = b := (k a).property
    rw [← eq]
    exact ⟨z _, hz _, htest _⟩
  choose w hw hsep using prepare
  choose rep hrep using (rangeFactorization_surjective (f := x))
  have cover (a : Omega2) (j : Fin b.1) :=
    cyl (((isBasis_countableBasis ℝ).isOpen (b.2 j).property).preimage
      (g a).val.property) (show w a j ∈ (g a).val.val ⁻¹' (b.2 j).val from hw a j)
  choose F hF using cover
  obtain ⟨u, t, hne, hagree⟩ :=
    hs b.1 (fun a j ↦ rep (w a j)) (fun a ↦ Finset.univ.biUnion (F a))
  apply hne
  apply g.injective
  symm
  apply hsep u
  intro j
  apply hF t j
  intro ξ hξ
  have eq := hagree j ξ (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _, hξ⟩)
  have aux (q : range x) : x (rep q) = q.val := congrArg Subtype.val (hrep q)
  rwa [aux, aux] at eq

/-! ## Bounded coordinate dependence -/

private theorem separated_cylinders {X : Set Cube} (f : CpSpace X)
    (p q : X) (h : f.val p ≠ f.val q) :
    ∃ (u v : ↥Base) (F : Finset Omega2), Disjoint u.val v.val ∧
      (∀ r : X, (∀ ξ ∈ F, r.val ξ = p.val ξ) → f.val r ∈ u.val) ∧
      (∀ r : X, (∀ ξ ∈ F, r.val ξ = q.val ξ) → f.val r ∈ v.val) := by
  obtain ⟨U, V, hU, hV, hp, hq, huv⟩ := t2_separation h
  obtain ⟨u, hu, hpu, huU⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hp hU
  obtain ⟨v, hv, hqv, hvV⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hq hV
  obtain ⟨F, hF⟩ := cyl (((isBasis_countableBasis ℝ).isOpen hu).preimage f.property)
    (show p ∈ f.val ⁻¹' u from hpu)
  obtain ⟨G, hG⟩ := cyl (((isBasis_countableBasis ℝ).isOpen hv).preimage f.property)
    (show q ∈ f.val ⁻¹' v from hqv)
  exact ⟨⟨u, hu⟩, ⟨v, hv⟩, F ∪ G, huv.mono huU hvV,
    fun r hr ↦ hF r fun ξ hξ ↦ hr ξ (Finset.mem_union_left _ hξ),
    fun r hr ↦ hG r fun ξ hξ ↦ hr ξ (Finset.mem_union_right _ hξ)⟩

/-- A real function on a dense row space depends only on a bounded set of columns.
If there were incompatible prescriptions agreeing below every cutoff, pressing down
would fix the part of their supports below the cutoff. Two opposite prescriptions
from different stages could then be realized on one row. -/
private theorem bounded_dependence (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (f : CpSpace (range x)) :
    ∃ a : Omega2, ∀ p q : range x, (∀ ξ < a, p.val ξ = q.val ξ) → f.val p = f.val q := by
  classical
  by_contra! h
  choose p q he hne using h
  choose u v F hdis hleft hright using fun a ↦ separated_cylinders f (p a) (q a) (hne a)
  obtain ⟨R, hR⟩ := stationary_root aleph0_lt_cof_omega2 IsStationary.univ F
  have : Countable ↥Base := (countable_countableBasis ℝ).to_subtype
  obtain ⟨w, hw⟩ := stationary_fiber aleph0_lt_cof_omega2 hR
    (fun a ↦ (u a, v a, fun i : ↥R ↦ (p a).val i.val)) (mk_le_aleph0.trans_lt aleph0_lt_cof_omega2)
  obtain ⟨a, ha, _⟩ := stationary_above hw (Classical.arbitrary Omega2)
  obtain ⟨c, hc⟩ := exists_gt_of_countable (F a).countable_toSet
  obtain ⟨b, hb, hcb⟩ := stationary_above hw c
  have hcommon := ha.2.trans hb.2.symm
  have hv : v a = v b := congrArg (fun z ↦ z.2.1) hcommon
  have hbits : ∀ ξ ∈ F a, ξ ∈ F b → (p a).val ξ = (q b).val ξ := by
    intro ξ hξ hξ'
    have hlt := (hc ξ hξ).trans hcb
    have hmem : ξ ∈ R := by
      rw [← hb.1.2]
      exact Finset.mem_filter.mpr ⟨hξ', hlt⟩
    have hh := congrArg (fun z ↦ z.2.2 ⟨ξ, hmem⟩) hcommon
    exact hh.trans (he b ξ hlt)
  let y : Cube := fun ξ ↦ if ξ ∈ F a then (p a).val ξ else (q b).val ξ
  obtain ⟨n, i, hi⟩ := hd a (F a ∪ F b) y
  let r := rangeFactorization x (a, n, i)
  refine Set.disjoint_left.mp (hdis a) (show f.val r ∈ (u a).val from ?_) ?_
  · apply hleft
    intro ξ hξ
    exact (hi ξ (Finset.mem_union_left _ hξ)).trans (ite_eq_left hξ)
  · rw [hv]
    apply hright
    intro ξ hξ
    refine (hi ξ (Finset.mem_union_right _ hξ)).trans ?_
    change (if ξ ∈ F a then (p a).val ξ else (q b).val ξ) = _
    split
    · exact hbits ξ ‹_› hξ
    · rfl

private theorem small_closure (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hp : ∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
      x (a, n, i) ξ = x (a, n, j) ξ)
    {D : Set (CpSpace (range x))} (hD : #D ≤ ℵ₁) :
    topPseudocharacter ↥(closure D) ≤ ℵ₀ := by
  choose A hA using fun f : D ↦ bounded_dependence x hd f.val
  obtain ⟨a, ha⟩ := exists_bound_of_lt_cof (s := range A)
    (mk_range_le.trans_lt (hD.trans_lt aleph_one_lt_cof_omega2))
  let row (n : ℕ) (i : Omega1) := rangeFactorization x (a, n, i)
  let ev (p : range x) (f : CpSpace (range x)) := f.val p
  have hev (p) : Continuous (ev p) := (continuous_apply p).comp continuous_subtypeVal
  let i₀ := Classical.arbitrary Omega1
  have heq (f : ↥(closure D)) (n i) : ev (row n i) f.val = ev (row n i₀) f.val := by
    refine closure_minimal (s := D) ?_ (isClosed_eq (hev (row n i)) (hev (row n i₀))) f.property
    intro g hg
    exact hA ⟨g, hg⟩ _ _ fun ξ hξ ↦ hp a n i i₀ ξ
      (hξ.trans (ha (A ⟨g, hg⟩) (mem_range_self _)))
  let test (f : ↥(closure D)) (n : ℕ) := ev (row n i₀) f.val
  have htest : Continuous test := continuous_pi fun n ↦ (hev _).comp continuous_subtypeVal
  have hinj : Function.Injective test := by
    intro f g h
    refine Subtype.ext (Subtype.ext ((dense_block x hd a).equalizer
      f.val.property g.val.property (funext fun p ↦ ?_)))
    exact (heq f p.1 p.2).trans ((congrFun h p.1).trans (heq g p.1 p.2).symm)
  refine small_pseudocharacter fun f ↦ ?_
  have hpre : test ⁻¹' {test f} = {f} := by
    ext g
    exact hinj.eq_iff
  rw [← hpre]
  exact (IsGδ.singleton _).preimage htest

/-- A matrix with dense blocks, simple initial segments, zero columns on countable
sets of rows and a finite-pattern reflection property refutes the implication. -/
theorem not_discretely_countable_pseudocharacter_of_matrix (x : Omega2 × ℕ × Omega1 → Omega2 → Bool)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Omega2 → Bool),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hp : ∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
      x (a, n, i) ξ = x (a, n, j) ξ)
    (hz : ∀ S : Set (Omega2 × ℕ × Omega1), S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false)
    (hs : ∀ (d : ℕ) (z : Omega2 → Fin d → Omega2 × ℕ × Omega1) (F : Omega2 → Finset Omega2),
      ∃ u t, u ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z u j) ξ = x (z t j) ξ) :
    ¬ QagtPartQ3.TkachukCpDiscretelyCountablePseudocharImpliesCountablePseudochar := by
  intro hall
  exact large_psi x hd hz (hall (range x) inferInstance fun _ hD ↦
    small_closure x hd hp (small_discrete x hs hD))

end TopologyByExample.OpenProblems.TierA.Op0831
