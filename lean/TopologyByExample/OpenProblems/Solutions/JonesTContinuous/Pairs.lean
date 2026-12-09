/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition

/-!
# Additivity of Jones's set function `T` on pairs

Let `X` be a compact Hausdorff connected space for which `T` is continuous on the Vietoris
hyperspace `2^X`. We prove `T({a, b}) = T({a}) ∪ T({b})` for all `a, b`
(`JonesTCont.jonesT_pair`). Call a pair `(a, b)` *bad* if this fails. The argument:

* the bad pairs form an open subset of `X × X` (`JonesTCont.isOpen_badPairs`), and a pair with
  `T({a}) ∩ T({b}) = ∅` that is not bad has a neighbourhood of pairs that are not bad
  (by the splitting criterion `jonesT_union_subset_of_separated`); so for fixed `a`, a
  preconnected set missing `T({a})` that contains one `b` with `(a, b)` bad consists of such
  points (`JonesTCont.bad_of_isPreconnected`);
* `T({a, b})` is connected for a bad pair (`JonesTCont.isPreconnected_jonesT_pair_of_bad`);
* if `(a, b)` is bad, `X` is connected im kleinen at the block `T({a})`
  (`JonesTCont.isCikAt_of_bad`): every open set containing `T({a})` contains a continuum whose
  interior contains `T({a})`;
* finally a point `y ∈ T({a, b}) \ (T({a}) ∪ T({b}))` would give a contradiction, by boundary
  bumping in the continuum `T({a, b})`.

We also introduce the saturation `jonesSat A = ⋃ a ∈ A, T({a})` and its basic properties.

Additivity under continuity of `T` is Corollary 3.8 of J. Camargo and C. Uzcátegui, *Continuity of
the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read),
derived there from their Theorem 3.7 and from results of S. Macías (Colloq. Math. 109 (2007)
163–170, Theorem 3.4; *Topics on Continua*, 2005, Corollary 3.2.15), which were not obtained. The
argument here is our own and does not follow that route. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- The saturation of `A` by the sets `T({y})`: the points `y` with `T({y})` meeting `A`. When
`T` is continuous this is `⋃ a ∈ A, T({a})` (`JonesTCont.jonesSat_eq_biUnion`). -/
def jonesSat (A : Set X) : Set X :=
  {y | (jonesT ({y} : Set X) ∩ A).Nonempty}

/-- Membership in `jonesSat A`, unfolded. -/
theorem mem_jonesSat {A : Set X} {y : X} :
    y ∈ jonesSat A ↔ (jonesT ({y} : Set X) ∩ A).Nonempty :=
  Iff.rfl

/-- `A ⊆ jonesSat A`. -/
theorem subset_jonesSat (A : Set X) : A ⊆ jonesSat A :=
  fun a ha => ⟨a, subset_jonesT _ rfl, ha⟩

/-- `jonesSat` is monotone. -/
theorem jonesSat_mono {A B : Set X} (h : A ⊆ B) : jonesSat A ⊆ jonesSat B :=
  fun _ hy => hy.mono (inter_subset_inter_right _ h)

/-- `jonesSat` commutes with binary unions. -/
theorem jonesSat_union (A B : Set X) : jonesSat (A ∪ B) = jonesSat A ∪ jonesSat B := by
  ext y
  simp only [jonesSat, mem_ofPred_eq, mem_union, inter_union_distrib_left, union_nonempty]

/-- If a preconnected set `S` meets the open set `B`, and every point of `S` outside `B` is an
interior point of the complement of `B`, then `S ⊆ B`. -/
theorem mem_of_isPreconnected {S B : Set X} (hS : IsPreconnected S) (hB : IsOpen B)
    (hgood : ∀ z ∈ S, z ∉ B → z ∈ interior Bᶜ) {b z : X} (hbS : b ∈ S) (hbB : b ∈ B)
    (hzS : z ∈ S) : z ∈ B := by
  by_contra hzB
  obtain ⟨w, -, hwB, hwB'⟩ := hS B (interior Bᶜ) hB isOpen_interior
    (fun w hw => (em (w ∈ B)).elim Or.inl fun h => Or.inr (hgood w hw h))
    ⟨b, hbS, hbB⟩ ⟨z, hzS, hgood z hzS hzB⟩
  exact interior_subset hwB' hwB

/-- Two disjoint closed sets of a normal space lie in open sets with disjoint closures. -/
theorem exists_open_closure_disjoint [NormalSpace X] {P Q : Set X} (hP : IsClosed P)
    (hQ : IsClosed Q) (hPQ : Disjoint P Q) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint (closure U) (closure V) := by
  obtain ⟨U₀, V₀, hU₀, hV₀, hPU, hQV, hUV⟩ := normal_separation hP hQ hPQ
  obtain ⟨U, hU, hPU', hUU⟩ := normal_exists_closure_subset hP hU₀ hPU
  obtain ⟨V, hV, hQV', hVV⟩ := normal_exists_closure_subset hQ hV₀ hQV
  exact ⟨U, V, hU, hV, hPU', hQV', hUV.mono hUU hVV⟩

section CompactT2

variable [CompactSpace X] [T2Space X]

/-- The splitting criterion in the form used below: if `A ⊆ U`, `B ⊆ V` and `T(A ∪ B) ⊆ U ∪ V`
for open sets `U`, `V` with disjoint closures, then `T(A ∪ B) ⊆ T(A) ∪ T(B)`. -/
theorem jonesT_union_subset_of_subset_open {A B U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : Disjoint (closure U) (closure V)) (hAU : A ⊆ U) (hBV : B ⊆ V)
    (hT : jonesT (A ∪ B) ⊆ U ∪ V) : jonesT (A ∪ B) ⊆ jonesT A ∪ jonesT B :=
  jonesT_union_subset_of_separated hU hV hUV (hUV.symm.mono_left (hBV.trans subset_closure))
    (hUV.mono_left (hAU.trans subset_closure)) hT

/-- If `T({x, y})` is covered by disjoint closed sets `P ∋ x` and `Q ∋ y`, then
`T({x, y}) ⊆ T({x}) ∪ T({y})`. -/
theorem jonesT_pair_subset_of_split {x y : X} {P Q : Set X} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (hcov : jonesT ({x, y} : Set X) ⊆ P ∪ Q) (hx : x ∈ P) (hy : y ∈ Q) :
    jonesT ({x, y} : Set X) ⊆ jonesT {x} ∪ jonesT {y} := by
  obtain ⟨U, V, hU, hV, hPU, hQV, hUV⟩ := exists_open_closure_disjoint hP hQ hPQ
  rw [insert_eq] at hcov ⊢
  exact jonesT_union_subset_of_subset_open hU hV hUV (singleton_subset_iff.2 (hPU hx))
    (singleton_subset_iff.2 (hQV hy)) (hcov.trans (union_subset_union hPU hQV))

/-- Along a continuous family `g` in `2^X`, the parameters `y` with `T(g y) ⊄ k y` form an open
set, when the sets `k y` are closed and depend upper semicontinuously on `y`. -/
theorem JonesTCont.isOpen_setOf_not_subset (h : JonesTCont X) {Y : Type*} [TopologicalSpace Y]
    {g : Y → VietorisHyperspace X} (hg : Continuous g) {k : Y → Set X}
    (hkc : ∀ y, IsClosed (k y)) (hk : ∀ U : Set X, IsOpen U → IsOpen {y | k y ⊆ U}) :
    IsOpen {y | ¬ jonesT (g y).val ⊆ k y} := by
  rw [isOpen_iff_forall_mem_open]
  intro y₀ hy₀
  obtain ⟨x, hxT, hxk⟩ := not_subset.1 hy₀
  obtain ⟨V, U, hV, hU, hxV, hkU, hVU⟩ :=
    normal_separation isClosed_singleton (hkc y₀) (disjoint_singleton_left.2 hxk)
  refine ⟨{y | k y ⊆ U} ∩ {y | (jonesT (g y).val ∩ V).Nonempty}, ?_,
    (hk U hU).inter (h.isOpen_inter hg hV), hkU, x, hxT, hxV rfl⟩
  rintro y ⟨hyU, w, hwT, hwV⟩ hsub
  exact disjoint_left.1 hVU hwV (hyU (hsub hwT))

end CompactT2

variable (X) in
/-- The pairs `(a, b)` for which `T({a, b}) ⊄ T({a}) ∪ T({b})`. -/
def badPairs : Set (X × X) :=
  {p | ¬ jonesT ({p.1, p.2} : Set X) ⊆ jonesT {p.1} ∪ jonesT ({p.2} : Set X)}

/-- Being a bad pair is symmetric. -/
theorem badPairs_swap {a b : X} (hab : (a, b) ∈ badPairs X) : (b, a) ∈ badPairs X := by
  intro h
  apply hab
  rw [pair_comm, union_comm]
  exact h

/-- `X` is *connected im kleinen at* `K` if every open set containing `K` contains a continuum
whose interior contains `K`. -/
def IsCikAt (K : Set X) : Prop :=
  ∀ O : Set X, IsOpen O → K ⊆ O →
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ K ⊆ interior W ∧ W ⊆ O

/-- If `X` is connected im kleinen at `T({y})`, `A` is closed and `y ∈ T(A)`, then `T({y})`
meets `A`. -/
theorem IsCikAt.inter_nonempty {y : X} (hcik : IsCikAt (jonesT ({y} : Set X))) {A : Set X}
    (hA : IsClosed A) (hy : y ∈ jonesT A) : (jonesT ({y} : Set X) ∩ A).Nonempty := by
  by_contra hne
  obtain ⟨W, hWc, hWn, hTW, hWO⟩ := hcik Aᶜ hA.isOpen_compl
    fun w hw hwA => hne ⟨w, hw, hwA⟩
  obtain ⟨w, hwW, hwA⟩ := hy W hWc hWn (hTW (subset_jonesT _ rfl))
  exact hWO hwW hwA

variable [CompactSpace X] [T2Space X] [ConnectedSpace X]

namespace JonesTCont

/-- `y ∈ jonesSat A` iff `y ∈ T({a})` for some `a ∈ A`. -/
theorem mem_jonesSat_iff (h : JonesTCont X) {A : Set X} {y : X} :
    y ∈ jonesSat A ↔ ∃ a ∈ A, y ∈ jonesT ({a} : Set X) := by
  constructor
  · rintro ⟨a, hay, haA⟩
    exact ⟨a, haA, h.mem_jonesT_singleton_comm.1 hay⟩
  · rintro ⟨a, haA, hya⟩
    exact ⟨a, h.mem_jonesT_singleton_comm.1 hya, haA⟩

/-- `jonesSat A = ⋃ a ∈ A, T({a})`. -/
theorem jonesSat_eq_biUnion (h : JonesTCont X) (A : Set X) :
    jonesSat A = ⋃ a ∈ A, jonesT ({a} : Set X) := by
  ext y
  simp only [h.mem_jonesSat_iff, mem_iUnion₂, exists_prop]

/-- `T({a}) ⊆ jonesSat A` for `a ∈ A`. -/
theorem jonesT_singleton_subset_jonesSat (h : JonesTCont X) {A : Set X} {a : X} (ha : a ∈ A) :
    jonesT ({a} : Set X) ⊆ jonesSat A :=
  fun _ hy => h.mem_jonesSat_iff.2 ⟨a, ha, hy⟩

/-- `jonesSat A ⊆ T(A)`. -/
theorem jonesSat_subset_jonesT (h : JonesTCont X) (A : Set X) : jonesSat A ⊆ jonesT A := by
  rintro y ⟨a, hay, haA⟩
  have hy : y ∈ jonesT ({a} : Set X) := by
    rw [h.jonesT_singleton_eq hay]
    exact subset_jonesT _ rfl
  exact jonesT_mono (singleton_subset_iff.2 haA) hy

omit [CompactSpace X] [ConnectedSpace X] in
/-- `jonesSat A` is closed for closed `A`. -/
theorem isClosed_jonesSat (h : JonesTCont X) {A : Set X} (hA : IsClosed A) :
    IsClosed (jonesSat A) := by
  rw [← isOpen_compl_iff]
  convert h.isOpen_subset continuous_vsing hA.isOpen_compl using 1
  ext y
  change ¬ (jonesT ({y} : Set X) ∩ A).Nonempty ↔ jonesT ({y} : Set X) ⊆ Aᶜ
  rw [subset_compl_iff_disjoint_right, disjoint_iff_inter_eq_empty, not_nonempty_iff_eq_empty]

/-- If `T({a})` and `T({b})` meet, the pair `(a, b)` is not bad. -/
theorem jonesT_pair_subset_of_inter (h : JonesTCont X) {a b : X}
    (hab : (jonesT ({a} : Set X) ∩ jonesT {b}).Nonempty) :
    jonesT ({a, b} : Set X) ⊆ jonesT {a} ∪ jonesT {b} := by
  obtain ⟨c, hca, hcb⟩ := hab
  have hba : jonesT ({b} : Set X) = jonesT {a} :=
    (h.jonesT_singleton_eq hcb).symm.trans (h.jonesT_singleton_eq hca)
  have hsub : ({a, b} : Set X) ⊆ jonesT {a} :=
    insert_subset_iff.2 ⟨subset_jonesT _ rfl, singleton_subset_iff.2 (hba ▸ subset_jonesT _ rfl)⟩
  exact ((jonesT_mono hsub).trans (h.jonesT_jonesT isClosed_singleton |>.le)).trans
    subset_union_left

omit [ConnectedSpace X] in
/-- The bad pairs form an open set. -/
theorem isOpen_badPairs (h : JonesTCont X) : IsOpen (badPairs X) := by
  refine h.isOpen_setOf_not_subset continuous_vpair (fun p => (isClosed_jonesT _).union
    (isClosed_jonesT _)) fun U hU => ?_
  simp only [union_subset_iff, ofPred_and]
  exact (h.isOpen_subset (continuous_vsing.comp continuous_fst) hU).inter
    (h.isOpen_subset (continuous_vsing.comp continuous_snd) hU)

omit [ConnectedSpace X] in
/-- A pair `(a, b)` that is not bad, with `T({a}) ∩ T({b}) = ∅`, has a neighbourhood of pairs
that are not bad. -/
theorem mem_interior_compl_badPairs (h : JonesTCont X) {a b : X} (hab : (a, b) ∉ badPairs X)
    (hdis : Disjoint (jonesT ({a} : Set X)) (jonesT {b})) :
    (a, b) ∈ interior (badPairs X)ᶜ := by
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    exists_open_closure_disjoint (isClosed_jonesT _) (isClosed_jonesT _) hdis
  have hgood : jonesT ({a, b} : Set X) ⊆ U ∪ V :=
    (not_not.1 hab).trans (union_subset_union haU hbV)
  refine mem_interior.2 ⟨{p | jonesT (vpair p).val ⊆ U ∪ V} ∩
    ({p | jonesT ((vsing ∘ Prod.fst) p).val ⊆ U} ∩ {p | jonesT ((vsing ∘ Prod.snd) p).val ⊆ V}),
    ?_, (h.isOpen_subset continuous_vpair (hU.union hV)).inter
      ((h.isOpen_subset (continuous_vsing.comp continuous_fst) hU).inter
        (h.isOpen_subset (continuous_vsing.comp continuous_snd) hV)), hgood, haU, hbV⟩
  rintro p ⟨h1, h2, h3⟩ hbad
  apply hbad
  have h2' : ({p.1} : Set X) ⊆ U := singleton_subset_iff.2 (h2 (subset_jonesT _ rfl))
  have h3' : ({p.2} : Set X) ⊆ V := singleton_subset_iff.2 (h3 (subset_jonesT _ rfl))
  have h1' : jonesT ({p.1} ∪ {p.2} : Set X) ⊆ U ∪ V := by rw [← insert_eq]; exact h1
  have := jonesT_union_subset_of_subset_open hU hV hUV h2' h3' h1'
  rwa [← insert_eq] at this

/-- For fixed `a`, a preconnected set `S` missing `T({a})` and containing a point `b` with
`(a, b)` bad consists of points `z` with `(a, z)` bad. -/
theorem bad_of_isPreconnected (h : JonesTCont X) {a : X} {S : Set X} (hS : IsPreconnected S)
    (hSa : Disjoint S (jonesT ({a} : Set X))) {b z : X} (hb : b ∈ S)
    (hbad : (a, b) ∈ badPairs X) (hz : z ∈ S) : (a, z) ∈ badPairs X := by
  have hcont : Continuous (Prod.mk a : X → X × X) := continuous_const.prodMk continuous_id
  refine mem_of_isPreconnected (B := Prod.mk a ⁻¹' badPairs X) hS
    (h.isOpen_badPairs.preimage hcont) (fun w hw hwB => ?_) hb hbad hz
  rw [← preimage_compl]
  refine preimage_interior_subset_interior_preimage hcont ?_
  exact h.mem_interior_compl_badPairs hwB (h.disjoint_jonesT_singleton
    fun hwa => disjoint_left.1 hSa hw hwa)

/-- For a bad pair, `T({a})` and `T({b})` are disjoint. -/
theorem disjoint_of_bad (h : JonesTCont X) {a b : X} (hab : (a, b) ∈ badPairs X) :
    Disjoint (jonesT ({a} : Set X)) (jonesT {b}) := by
  rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
  exact fun hne => hab (h.jonesT_pair_subset_of_inter hne)

/-- For a bad pair `(a, b)`, `T({a, b})` is preconnected. -/
theorem isPreconnected_jonesT_pair_of_bad {a b : X}
    (hab : (a, b) ∈ badPairs X) : IsPreconnected (jonesT ({a, b} : Set X)) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  set s := jonesT ({a, b} : Set X) with hs_def
  have hs : IsClosed s := isClosed_jonesT _
  have hPQ : Disjoint (s ∩ u) (s ∩ v) := disjoint_left.2 fun y hyu hyv => by
    have : y ∈ s ∩ (u ∩ v) := ⟨hyu.1, hyu.2, hyv.2⟩
    rw [hdis] at this
    exact this
  have hseq : s = (s ∩ u) ∪ (s ∩ v) := by
    rw [← inter_union_distrib_left]
    exact (inter_eq_left.2 hcov).symm
  by_cases hQ : Disjoint (s ∩ v) ({a, b} : Set X)
  · left
    have hQe := eq_empty_of_jonesT_eq_union (hs.inter hu) (hs.inter hv) hPQ hseq hQ
    intro y hy
    refine (hcov hy).resolve_right fun hyv => ?_
    have : y ∈ s ∩ v := ⟨hy, hyv⟩
    rw [hQe] at this
    exact this
  by_cases hP : Disjoint (s ∩ u) ({a, b} : Set X)
  · right
    have hPe := eq_empty_of_jonesT_eq_union (hs.inter hv) (hs.inter hu) hPQ.symm
      (hseq.trans (union_comm _ _)) hP
    intro y hy
    refine (hcov hy).resolve_left fun hyu => ?_
    have : y ∈ s ∩ u := ⟨hy, hyu⟩
    rw [hPe] at this
    exact this
  exfalso
  obtain ⟨x, hxQ, hx⟩ := not_disjoint_iff.1 hQ
  obtain ⟨x', hxP, hx'⟩ := not_disjoint_iff.1 hP
  apply hab
  have hcov' : s ⊆ (s ∩ u) ∪ (s ∩ v) := hseq.le
  simp only [mem_insert_iff, mem_singleton_iff] at hx hx'
  rcases hx with rfl | rfl <;> rcases hx' with rfl | rfl
  · exact absurd hxQ (disjoint_left.1 hPQ hxP)
  · exact jonesT_pair_subset_of_split (hs.inter hv) (hs.inter hu) hPQ.symm
      (hcov'.trans (union_comm _ _).le) hxQ hxP
  · exact jonesT_pair_subset_of_split (hs.inter hu) (hs.inter hv) hPQ hcov' hxP hxQ
  · exact absurd hxQ (disjoint_left.1 hPQ hxP)

/-- If `(a, b)` is a bad pair, `X` is connected im kleinen at `T({a})`. -/
theorem isCikAt_of_bad (h : JonesTCont X) {a b : X} (hab : (a, b) ∈ badPairs X) :
    IsCikAt (jonesT ({a} : Set X)) := by
  intro O hO haO
  have hdis := h.disjoint_of_bad hab
  obtain ⟨U, hU, haU, hUO⟩ := normal_exists_closure_subset (isClosed_jonesT _) hO haO
  have hC : IsPreconnected (jonesT ({a, b} : Set X)) := isPreconnected_jonesT_pair_of_bad hab
  have hM : IsOpen {z | jonesT (vpair (a, z)).val ⊆ U} :=
    h.isOpen_subset (continuous_vpair.comp (continuous_const.prodMk continuous_id)) hU
  have haM : jonesT ({a} : Set X) ⊆ {z | jonesT (vpair (a, z)).val ⊆ U} := fun c hc => by
    have hsub : ({a, c} : Set X) ⊆ jonesT {a} :=
      insert_subset_iff.2 ⟨subset_jonesT _ rfl, singleton_subset_iff.2 hc⟩
    exact (jonesT_mono hsub).trans ((h.jonesT_jonesT isClosed_singleton).le.trans haU)
  have hbC : b ∈ jonesT ({a, b} : Set X) \ jonesT {a} :=
    ⟨subset_jonesT _ (Or.inr rfl), fun hb => disjoint_left.1 hdis hb (subset_jonesT _ rfl)⟩
  obtain ⟨c, hcL, hca⟩ := closure_connectedComponentIn_diff_inter_nonempty hC
    (isClosed_jonesT _).isCompact (isClosed_jonesT _)
    ⟨a, subset_jonesT _ (Or.inl rfl), subset_jonesT _ rfl⟩ hbC
  obtain ⟨z, hzM, hzL⟩ := mem_closure_iff.1 hcL _ hM (haM hca)
  have hzbad : (a, z) ∈ badPairs X :=
    h.bad_of_isPreconnected isPreconnected_connectedComponentIn
      (disjoint_left.2 fun w hw =>
        (connectedComponentIn_subset (jonesT ({a, b} : Set X) \ jonesT {a}) b hw).2)
      (mem_connectedComponentIn hbC) hab hzL
  set N : Set X := {a' | jonesT (vpair (a', z)).val ⊆ U} ∩ {a' | (a', z) ∈ badPairs X}
  have hcz : Continuous (fun a' : X => (a', z)) := continuous_id.prodMk continuous_const
  have hN : IsOpen N := (h.isOpen_subset (continuous_vpair.comp hcz) hU).inter
    (h.isOpen_badPairs.preimage hcz)
  have haN : a ∈ N := ⟨hzM, hzbad⟩
  set S : Set X := ⋃₀ ((fun a' => jonesT ({a', z} : Set X)) '' N)
  have hS : IsPreconnected S := isPreconnected_sUnion z _
    (by rintro _ ⟨a', -, rfl⟩; exact subset_jonesT _ (Or.inr rfl))
    (by rintro _ ⟨a', ha', rfl⟩; exact isPreconnected_jonesT_pair_of_bad ha'.2)
  have hSU : S ⊆ U := sUnion_subset (by rintro _ ⟨a', ha', rfl⟩; exact ha'.1)
  have haS : a ∈ S := ⟨_, ⟨a, haN, rfl⟩, subset_jonesT _ (Or.inl rfl)⟩
  have hO' : IsOpen {y | (jonesT (vsing y).val ∩ N).Nonempty} := h.isOpen_inter continuous_vsing hN
  have hsatS : {y | (jonesT (vsing y).val ∩ N).Nonempty} ⊆ S := by
    rintro y ⟨a', hay, ha'N⟩
    exact ⟨_, ⟨a', ha'N, rfl⟩, jonesT_mono (singleton_subset_iff.2 (mem_insert _ _))
      (h.mem_jonesT_singleton_comm.1 hay)⟩
  have hasat : jonesT ({a} : Set X) ⊆ {y | (jonesT (vsing y).val ∩ N).Nonempty} :=
    fun c hc => ⟨a, h.mem_jonesT_singleton_comm.1 hc, haN⟩
  exact ⟨closure S, isClosed_closure.isCompact, ⟨⟨a, subset_closure haS⟩, hS.closure⟩,
    hasat.trans (interior_maximal (hsatS.trans subset_closure) hO'),
    (closure_mono hSU).trans hUO⟩

/-- No pair is bad: `T({a, b}) ⊆ T({a}) ∪ T({b})`. -/
theorem jonesT_pair_subset (h : JonesTCont X) (a b : X) :
    jonesT ({a, b} : Set X) ⊆ jonesT {a} ∪ jonesT {b} := by
  by_contra hab
  change (a, b) ∈ badPairs X at hab
  obtain ⟨y, hyT, hyab⟩ := not_subset.1 hab
  simp only [mem_union, not_or] at hyab
  obtain ⟨hya, hyb⟩ := hyab
  have good_y : ∀ x ∈ ({a, b} : Set X), (y, x) ∉ badPairs X := by
    intro x _ hbad
    obtain ⟨w, hwy, hw⟩ := (h.isCikAt_of_bad hbad).inter_nonempty
      ((Set.finite_singleton b).insert a).isClosed hyT
    rcases hw with rfl | rfl
    · exact hya (h.mem_jonesT_singleton_comm.1 hwy)
    · exact hyb (h.mem_jonesT_singleton_comm.1 hwy)
  have hdis := h.disjoint_of_bad hab
  have hC : IsPreconnected (jonesT ({a, b} : Set X)) := isPreconnected_jonesT_pair_of_bad hab
  have hyL : y ∈ jonesT ({a, b} : Set X) \ jonesT {b} := ⟨hyT, hyb⟩
  set L := connectedComponentIn (jonesT ({a, b} : Set X) \ jonesT {b}) y
  have hLsub : L ⊆ jonesT ({a, b} : Set X) \ jonesT {b} := connectedComponentIn_subset _ _
  have hyL' : y ∈ L := mem_connectedComponentIn hyL
  by_cases hLa : (L ∩ jonesT {a}).Nonempty
  · obtain ⟨c, hcL, hca⟩ := hLa
    have hpre : IsPreconnected (L ∪ jonesT {a}) := IsPreconnected.union c hcL hca
      isPreconnected_connectedComponentIn (isConnected_jonesT_singleton a).isPreconnected
    have hdisj : Disjoint (L ∪ jonesT {a}) (jonesT ({b} : Set X)) :=
      disjoint_union_left.2 ⟨disjoint_left.2 fun w hw => (hLsub hw).2, hdis⟩
    exact good_y b (Or.inr rfl) (badPairs_swap (h.bad_of_isPreconnected hpre hdisj
      (Or.inr (subset_jonesT _ rfl)) (badPairs_swap hab) (Or.inl hyL')))
  · obtain ⟨c, hcL, hcb⟩ := closure_connectedComponentIn_diff_inter_nonempty hC
      (isClosed_jonesT _).isCompact (isClosed_jonesT _)
      ⟨b, subset_jonesT _ (Or.inr rfl), subset_jonesT _ rfl⟩ hyL
    have hpre1 : IsPreconnected (L ∪ {c}) := isPreconnected_connectedComponentIn.subset_closure
      subset_union_left (union_subset subset_closure (singleton_subset_iff.2 hcL))
    have hpre : IsPreconnected ((L ∪ {c}) ∪ jonesT {b}) := IsPreconnected.union c (Or.inr rfl)
      hcb hpre1 (isConnected_jonesT_singleton b).isPreconnected
    have hdisj : Disjoint ((L ∪ {c}) ∪ jonesT {b}) (jonesT ({a} : Set X)) := by
      refine disjoint_union_left.2 ⟨disjoint_union_left.2 ⟨?_, ?_⟩, hdis.symm⟩
      · rw [disjoint_iff_inter_eq_empty]
        exact not_nonempty_iff_eq_empty.1 hLa
      · exact disjoint_singleton_left.2 fun hca => disjoint_left.1 hdis hca hcb
    exact good_y a (Or.inl rfl) (badPairs_swap (h.bad_of_isPreconnected hpre hdisj
      (Or.inr (subset_jonesT _ rfl)) hab (Or.inl (Or.inl hyL'))))

/-- **Additivity on pairs.** `T({a, b}) = T({a}) ∪ T({b})`. -/
theorem jonesT_pair (h : JonesTCont X) (a b : X) :
    jonesT ({a, b} : Set X) = jonesT {a} ∪ jonesT {b} :=
  subset_antisymm (h.jonesT_pair_subset a b)
    (union_subset (jonesT_mono (by simp)) (jonesT_mono (by simp)))

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
