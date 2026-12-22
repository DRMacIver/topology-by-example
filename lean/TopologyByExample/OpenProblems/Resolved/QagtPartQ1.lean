/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ1`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AlexFinite.lean
section _Consolidated_001

/-!
# Property C in a finite product of real lines

For a compact subspace of a finite product of real lines, take a common mesh
smaller than the Lebesgue numbers of the first covers. Give the grid in each row
a different shift. Each coordinate of a point can lie on the boundary of the
grid in at most one row. One more row than the number of coordinates is therefore
enough, and the open grid cells in that row give disjoint refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set
open TopologyByExample.OpenProblems.QagtPartQ1

namespace TopologyByExample.OpenProblems.Solutions.AlexFinite

variable {ι : Type}

private def cell (Y : Set (ι → ℝ)) (ε s : ℝ) (k : ι → ℤ) : Set Y :=
  ⋂ i, (fun x : Y ↦ x.val i / ε) ⁻¹' Ioo ((k i : ℝ) + s) ((k i : ℝ) + s + 1)

private theorem mem_cell {Y : Set (ι → ℝ)} {ε s : ℝ} {k : ι → ℤ} {x : Y} :
    x ∈ cell Y ε s k ↔
      ∀ i, (k i : ℝ) + s < x.val i / ε ∧ x.val i / ε < (k i : ℝ) + s + 1 :=
  mem_iInter

private theorem isOpen_cell [Finite ι] (Y : Set (ι → ℝ)) (ε s : ℝ) (k : ι → ℤ) :
    IsOpen (cell Y ε s k) := by
  refine isOpen_iInter_of_finite fun i ↦ isOpen_Ioo.preimage ?_
  have hc : Continuous (fun x : Y ↦ x.val i) := (continuous_apply i).comp continuous_subtypeVal
  exact hc.div_const ε

private theorem disjoint_cell {Y : Set (ι → ℝ)} (ε s : ℝ) {k l : ι → ℤ} (hne : k ≠ l) :
    Disjoint (cell Y ε s k) (cell Y ε s l) := by
  apply Set.disjoint_left.mpr
  intro x hx hxl
  apply hne
  funext i
  obtain ⟨hk₁, hk₂⟩ := mem_cell.mp hx i
  obtain ⟨hl₁, hl₂⟩ := mem_cell.mp hxl i
  rcases lt_trichotomy (k i) (l i) with hlt | heq | hgt
  · have h : (k i : ℝ) + 1 ≤ (l i : ℝ) := by
      exact_mod_cast (show k i + 1 ≤ l i by omega)
    linarith
  · exact heq
  · have h : (l i : ℝ) + 1 ≤ (k i : ℝ) := by
      exact_mod_cast (show l i + 1 ≤ k i by omega)
    linarith

private theorem dist_lt_of_mem_cell [Fintype ι] {Y : Set (ι → ℝ)} {ε s : ℝ} (hε : 0 < ε)
    {k : ι → ℤ} {x y : Y} (hx : x ∈ cell Y ε s k) (hy : y ∈ cell Y ε s k) :
    dist y x < ε := by
  rw [Subtype.dist_eq]
  refine (dist_pi_lt_iff hε).mpr fun i ↦ ?_
  obtain ⟨hx₁, hx₂⟩ := mem_cell.mp hx i
  obtain ⟨hy₁, hy₂⟩ := mem_cell.mp hy i
  have hlo : -1 < y.val i / ε - x.val i / ε := by linarith
  have hhi : y.val i / ε - x.val i / ε < 1 := by linarith
  rw [← sub_div] at hlo hhi
  rw [Real.dist_eq, abs_lt]
  constructor
  · linarith [(lt_div_iff₀ hε).mp hlo]
  · linarith [(div_lt_iff₀ hε).mp hhi]

private theorem integer_eq_of_translate_eq {a b : ℤ} {s t : ℝ}
    (hs : s ∈ Ico 0 1) (ht : t ∈ Ico 0 1) (h : (a : ℝ) + s = (b : ℝ) + t) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have hstep : (a : ℝ) + 1 ≤ (b : ℝ) := by
      exact_mod_cast (show a + 1 ≤ b by omega)
    linarith [hs.2, ht.1]
  · exact hab
  · have hstep : (b : ℝ) + 1 ≤ (a : ℝ) := by
      exact_mod_cast (show b + 1 ≤ a by omega)
    linarith [ht.2, hs.1]

private theorem exists_cell [Fintype ι] {Y : Set (ι → ℝ)} (ε : ℝ) (x : Y) :
    ∃ r : Fin (Fintype.card ι + 1), ∃ k : ι → ℤ,
      x ∈ cell Y ε ((r.val : ℝ) / (Fintype.card ι + 1 : ℕ)) k := by
  classical
  let N := Fintype.card ι + 1
  have hN : 0 < (N : ℝ) := by dsimp only [N]; positivity
  let shift (r : Fin N) : ℝ := (r.val : ℝ) / N
  have hshift (r : Fin N) : shift r ∈ Ico (0 : ℝ) 1 :=
    ⟨by dsimp only [shift]; positivity, (div_lt_one hN).mpr (by exact_mod_cast r.isLt)⟩
  change ∃ r : Fin N, ∃ k : ι → ℤ, x ∈ cell Y ε (shift r) k
  by_contra! h
  have hbad (r : Fin N) :
      ∃ i : ι, ∃ a : ℤ, x.val i / ε = (a : ℝ) + shift r := by
    by_contra! hgood
    let k (i : ι) : ℤ := ⌊x.val i / ε - shift r⌋
    apply h r k
    apply mem_cell.mpr
    intro i
    have hfloor := Int.floor_le (x.val i / ε - shift r)
    have hceil := Int.lt_floor_add_one (x.val i / ε - shift r)
    change (k i : ℝ) ≤ _ at hfloor
    change _ < (k i : ℝ) + 1 at hceil
    exact ⟨lt_of_le_of_ne (by linarith) (Ne.symm (hgood i (k i))), by linarith⟩
  choose i a he using hbad
  have hinj : Function.Injective i := by
    intro r s hrs
    have hrs' : (a r : ℝ) + shift r = (a s : ℝ) + shift s := by
      rw [← he r, ← he s, hrs]
    have ha : a r = a s := integer_eq_of_translate_eq (hshift r) (hshift s) hrs'
    have heq : shift r = shift s := by rw [ha] at hrs'; linarith
    apply Fin.ext
    exact_mod_cast ((div_left_inj₀ hN.ne').mp heq)
  have hcard := Fintype.card_le_of_injective i hinj
  simp only [Fintype.card_fin, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero, N] at hcard

/-- A compact subspace of a finite product of real lines has property C. -/
theorem propertyC [Finite ι] (Y : Set (ι → ℝ)) [CompactSpace Y] : QagtPartQ1.IsCSpace ↥Y := by
  classical
  let := Fintype.ofFinite ι
  intro U hU
  let N := Fintype.card ι + 1
  have hLeb (r : Fin N) : ∃ d : ℝ, 0 < d ∧ ∀ x : Y, ∃ W ∈ U r.val,
      Metric.ball x d ⊆ W := by
    obtain ⟨d, hd, hcover⟩ := lebesgue_number_lemma_of_metric_sUnion
      (s := (univ : Set Y)) isCompact_univ (hU r.val).1 (hU r.val).2.ge
    exact ⟨d, hd, fun x ↦ hcover x (mem_univ x)⟩
  choose d hd hcover using hLeb
  obtain ⟨r₀, _, hmin⟩ := Finset.exists_min_image Finset.univ d Finset.univ_nonempty
  let ε := d r₀
  have hε : 0 < ε := hd r₀
  let shift (m : ℕ) : ℝ := (m : ℝ) / (N : ℝ)
  let V (m : ℕ) : Set (Set Y) :=
    {W | m < N ∧ ∃ k, W = cell Y ε (shift m) k ∧ W.Nonempty}
  refine ⟨V, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro m
    constructor
    · rintro _ ⟨hm, k, rfl, x, hx⟩
      obtain ⟨W, hW, hball⟩ := hcover ⟨m, hm⟩ x
      refine ⟨isOpen_cell Y ε (shift m) k, W, hW, fun y hy ↦ hball ?_⟩
      apply Metric.mem_ball.mpr
      exact (dist_lt_of_mem_cell hε hx hy).trans_le (hmin _ (Finset.mem_univ _))
    · rintro _ ⟨_, k, rfl, _⟩ _ ⟨_, l, rfl, _⟩ hne
      exact disjoint_cell ε (shift m) (fun e ↦ hne (congrArg (cell Y ε (shift m)) e))
  · obtain ⟨r, k, hx⟩ := exists_cell ε x
    exact mem_iUnion.mpr ⟨r.val, mem_sUnion.mpr ⟨_, ⟨r.isLt, k, rfl, x, hx⟩, hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.AlexFinite

end
end _Consolidated_001

-- Source: AlexMap.lean
section _Consolidated_002

/-!
# Finite-coordinate maps on partitions

A finite family of continuous real functions on a compact Hausdorff space can
distinguish points up to any prescribed open cover. Restricting to a closed
partition and taking the image gives an ω-map onto a compact subspace of a
finite product of real lines. This works even when the cover depends on the
two massive sets to be separated.

Consequently a class containing all such compacta cannot have a nondegenerate
compact Hausdorff Alexandroff manifold in the sense of Todorov and Valov,
*Generalized Cantor manifolds and indecomposable continua*, Definition 1.1.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AlexMap

open QagtPartQ1

variable {X : Type} [TopologicalSpace X]

/-- For closed partitions of compact spaces and Hausdorff targets, the fiber
condition gives the open cover of the target in the definition on p. 94 of
Todorov and Valov. Each fiber has a neighborhood whose entire inverse image
still lies in the chosen member of the original cover. -/
theorem target_cover [CompactSpace X] {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {ω : Set (Set X)} (ho : ∀ U ∈ ω, IsOpen U) {P : Set X} (hp : IsClosed P)
    {g : P → Y} (hg : IsOmegaMap ω P g) :
    ∃ γ : Set (Set Y), (∀ V ∈ γ, IsOpen V) ∧ ⋃₀ γ = univ ∧
      ∀ V ∈ γ, ∃ U ∈ ω, Subtype.val '' (g ⁻¹' V) ⊆ U := by
  let : CompactSpace ↥P := isCompact_iff_compactSpace.mp hp.isCompact
  let V (U : Set X) := (g '' (Subtype.val ⁻¹' U)ᶜ)ᶜ
  refine ⟨V '' ω, ?_, eq_univ_of_forall fun y ↦ ?_, ?_⟩
  · rintro _ ⟨U, hu, rfl⟩
    have hc : IsClosed ((Subtype.val : P → X) ⁻¹' U)ᶜ :=
      ((ho U hu).preimage continuous_subtypeVal).isClosed_compl
    exact (hg.1.isClosedMap _ hc).isOpen_compl
  · obtain ⟨U, hu, hsub⟩ := hg.2.2 y
    refine mem_sUnion.mpr ⟨V U, mem_image_of_mem _ hu, ?_⟩
    rintro ⟨x, hx, rfl⟩
    exact hx (hsub ⟨x, rfl, rfl⟩)
  · rintro _ ⟨U, hu, rfl⟩
    refine ⟨U, hu, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra fun hn ↦ hx ⟨x, hn, rfl⟩

/-- For each point, choose a continuous coordinate vanishing outside some cover member.
Finitely many of the nonzero sets still cover the space. -/
theorem exists_omegaMap [CompactSpace X] [T2Space X] {ω : Set (Set X)}
    (ho : ∀ U ∈ ω, IsOpen U) (hc : ⋃₀ ω = univ) {P : Set X} (hp : IsClosed P) :
    ∃ (ι : Type) (_ : Fintype ι) (Y : Set (ι → ℝ)) (g : P → Y),
      CompactSpace ↥Y ∧ IsOmegaMap ω P g := by
  classical
  have sep (x : X) : ∃ (U : Set X) (f : C(X, ℝ)), U ∈ ω ∧ f x ≠ 0 ∧
      ∀ z, f z ≠ 0 → z ∈ U := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ ω by rw [hc]; exact mem_univ _)
    obtain ⟨f, hz, hone, _⟩ := exists_continuous_zero_one_of_isClosed
      (ho U hu).isClosed_compl isClosed_singleton
      (disjoint_singleton_right.mpr (not_not.mpr hx))
    have hfx : f x = 1 := hone (mem_singleton x)
    exact ⟨U, f, hu, hfx ▸ one_ne_zero, fun z h ↦ by_contra fun hz' ↦ h (hz hz')⟩
  choose U f hu hx hs using sep
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ {z | f x z ≠ 0})
    (fun x ↦ isOpen_ne_fun (f x).continuous continuous_const)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let F : P → (↥s → ℝ) := fun z i ↦ f i.val z.val
  have hF : Continuous F := continuous_pi fun i ↦ (f i.val).continuous.comp continuous_subtypeVal
  let : CompactSpace ↥P := isCompact_iff_compactSpace.mp hp.isCompact
  refine ⟨↥s, inferInstance, range F, rangeFactorization F,
    isCompact_iff_compactSpace.mp (isCompact_range hF), hF.rangeFactorization,
    rangeFactorization_surjective, ?_⟩
  rintro ⟨_, z, rfl⟩
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (hcov (mem_univ z.val))
  refine ⟨U i, hu i, ?_⟩
  rintro _ ⟨w, hw, rfl⟩
  have he : f i w.val = f i z.val := congrFun (congrArg Subtype.val
    (show rangeFactorization F w = rangeFactorization F z from hw)) ⟨i, hi⟩
  exact hs i w.val (he.symm ▸ (show f i z.val ≠ 0 from hn))

/-- Every nondegenerate compact Hausdorff space has a partition between two
disjoint closed sets with nonempty interiors. -/
theorem exists_partition [CompactSpace X] [T2Space X] [Nontrivial X] :
    ∃ A B P : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      (interior A).Nonempty ∧ (interior B).Nonempty ∧ QagtPartQ1.IsPartitionBetween A B P := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨S, hs, hxs, hsu, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton hu (singleton_subset_iff.mpr hx)
  obtain ⟨T, ht, hyt, htv, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton hv (singleton_subset_iff.mpr hy)
  refine ⟨closure S, closure T, (U ∪ V)ᶜ, isClosed_closure, isClosed_closure, hd.mono hsu htv,
    ⟨x, interior_maximal subset_closure hs (hxs (mem_singleton x))⟩,
    ⟨y, interior_maximal subset_closure ht (hyt (mem_singleton y))⟩,
    (hu.union hv).isClosed_compl, disjoint_compl_left_iff_subset.mpr (union_subset_union hsu htv),
    U, V, hu, hv, hd, hsu, htv, (compl_compl _).symm⟩

/-- When the target class contains the compact Euclidean subspaces, the only
compact Alexandroff manifolds have at most one point. -/
theorem subsingleton_of_alexandroff {𝒞 : ∀ Y : Type, TopologicalSpace Y → Prop}
    (h : IsAlexandroffManifoldFor 𝒞 X)
    (h𝒞 : ∀ (ι : Type) [Fintype ι] (Y : Set (ι → ℝ)) [CompactSpace Y], 𝒞 Y inferInstance) :
    Subsingleton X := by
  obtain ⟨hcomp, ht, h⟩ := h
  refine subsingleton_iff.mpr fun x y ↦ ?_
  by_contra hxy
  let : Nontrivial X := ⟨x, y, hxy⟩
  obtain ⟨A, B, P, ha, hb, hd, hai, hbi, hp⟩ := exists_partition (X := X)
  obtain ⟨ω, ho, hc, hn⟩ := h A B ha hb hd hai hbi
  obtain ⟨ι, fi, Y, g, hy, hg⟩ := exists_omegaMap ho hc hp.1
  exact hn P hp Y _ g hy inferInstance (h𝒞 ι Y) hg

/-- A space with at most one point satisfies the Mazurkiewicz condition for every class. -/
theorem mazurkiewicz_of_subsingleton [CompactSpace X] [T2Space X] [Subsingleton X]
    (𝒞 : ∀ Y : Type, TopologicalSpace Y → Prop) : IsMazurkiewiczManifoldFor 𝒞 X := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  rintro A B _ _ hd ⟨x, hx⟩ ⟨y, hy⟩
  exact (disjoint_left.mp hd (interior_subset hx)
    ((Subsingleton.elim y x) ▸ (show y ∈ B from interior_subset hy))).elim

end TopologyByExample.OpenProblems.Solutions.AlexMap

end
end _Consolidated_002

-- Source: DimCountablyCompactC.lean
section _Consolidated_003

/-!
# A closed map with singleton fibers onto a weakly infinite-dimensional space

For the C-space case of Question 6.1 of V. V. Fedorchuk, *Questions on dimensions
modulo simplicial complexes. II. Infinite-dimensional spaces* (2010), p. 50,
take the identity on the countable ordinals. The space is countably compact.
Of two disjoint closed sets at least one is compact, giving clopen separation.
But the cover by bounded initial segments has no σ-disjoint open refinement.
V. A. Chatyrko records this example in *On factorization theorem for transfinite
dimension dimC* (2000), p. 357.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CountableOrdinals

open QagtPartQ1

private theorem compact_or_compact {A B : Set OmegaOne} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) : IsCompact A ∨ IsCompact B := by
  have compact {S : Set OmegaOne} (hc : IsClosed S) (hs : BddAbove S) : IsCompact S := by
    obtain ⟨b, h⟩ := hs
    exact (OmegaOne.isCompact_Iic b).of_isClosed_subset hc fun _ hx ↦ h hx
  by_cases hA : BddAbove A
  · exact Or.inl (compact ha hA)
  by_cases hB : BddAbove B
  · exact Or.inr (compact hb hB)
  obtain ⟨a, ha', hl⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hA hB
  have mem {S : Set OmegaOne} (hc : IsClosed S)
      (h : ∀ b < a, ∃ x ∈ S, b < x ∧ x < a) : a ∈ S := by
    have hsup : IsLUB (S ∩ Iio a) a := by
      refine ⟨fun _ hx ↦ hx.2.le, fun b hb ↦ le_of_not_gt fun hba ↦ ?_⟩
      obtain ⟨x, hx, hbx, hxa⟩ := h b hba
      exact hbx.not_ge (hb ⟨hx, hxa⟩)
    obtain ⟨x, hx, _, hxa⟩ := h ⊥ (bot_lt_iff_ne_bot.mpr fun e ↦ ha'.not_isMin (e ▸ isMin_bot))
    exact hc.closure_eq ▸ closure_mono inter_subset_left
      (hsup.mem_closure ⟨x, hx, hxa⟩)
  exact False.elim (disjoint_left.mp hd (mem ha fun b h ↦ (hl b h).1)
    (mem hb fun b h ↦ (hl b h).2))

/-- Any disjoint closed pair on the countable ordinals admits an empty partition. -/
theorem weak : IsWeaklyInfiniteDimensional OmegaOne := by
  intro A B h
  have sep (n : ℕ) : ∃ U V : Set OmegaOne, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      A n ⊆ U ∧ B n ⊆ V ∧ U ∪ V = univ := by
    obtain ⟨ha, hb, hd⟩ := h n
    rcases compact_or_compact ha hb hd with hA | hB
    · obtain ⟨C, hac, hcb⟩ := ClopenPatterns.exists_clopen_between hA hb.isOpen_compl
        (fun _ hx hy ↦ disjoint_left.mp hd hx hy)
      exact ⟨C, (C : Set OmegaOne)ᶜ, C.isClopen.isOpen, C.isClopen.isClosed.isOpen_compl,
        disjoint_compl_right, hac, fun _ hx hy ↦ hcb hy hx, union_compl_self _⟩
    · obtain ⟨C, hbc, hca⟩ := ClopenPatterns.exists_clopen_between hB ha.isOpen_compl
        (fun _ hx hy ↦ disjoint_left.mp hd hy hx)
      exact ⟨(C : Set OmegaOne)ᶜ, C, C.isClopen.isClosed.isOpen_compl, C.isClopen.isOpen,
        disjoint_compl_left, fun _ hx hy ↦ hca hy hx, hbc, compl_union_self _⟩
  choose U V ho hp hd ha hb hu using sep
  refine ⟨U, V, fun n ↦ ⟨ho n, hp n, hd n, ha n, hb n⟩, ?_⟩
  exact eq_empty_of_subset_empty ((iInter_subset _ 0).trans (by rw [hu, compl_univ]))

/-- The cover by bounded initial segments has no σ-disjoint open refinement. -/
theorem not_propertyC : ¬ IsCSpace OmegaOne := by
  intro hc
  have hcov : ⋃₀ range (Iic : OmegaOne → Set OmegaOne) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, self_mem_Iic⟩
  obtain ⟨V, hv, hu⟩ := hc (fun _ ↦ range Iic) (fun _ ↦
    ⟨by rintro _ ⟨x, rfl⟩; exact OmegaOne.isOpen_Iic x, hcov⟩)
  have step (x : OmegaOne) : ∃ y, x < y ∧ ∀ n, ∀ W ∈ V n, x ∈ W → y ∉ W := by
    have bound (n : ℕ) : ∃ b : OmegaOne, ∀ W ∈ V n, x ∈ W → W ⊆ Iic b := by
      by_cases hx : x ∈ ⋃₀ V n
      · obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
        obtain ⟨_, ⟨b, rfl⟩, hb⟩ := ((hv n).1 U hU).2
        refine ⟨b, fun W hW hxW ↦ ?_⟩
        have he : U = W := by
          by_contra hn
          exact disjoint_left.mp ((hv n).2 hU hW hn) hxU hxW
        exact he ▸ hb
      exact ⟨x, fun W hW hxW ↦ (hx (mem_sUnion.mpr ⟨W, hW, hxW⟩)).elim⟩
    choose b hb using bound
    obtain ⟨y, hy, hby⟩ := OmegaOne.exists_gt_and_forall_gt x b
    exact ⟨y, hy, fun n W hW hxW hyW ↦ (hby n).not_ge (hb n W hW hxW hyW)⟩
  choose f hf hmiss using step
  let x : ℕ → OmegaOne := Nat.rec ⊥ fun _ a ↦ f a
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun n ↦ hf (x n)
  have ht := tendsto_atTop_ciSup hx.monotone (OmegaOne.bddAbove_of_countable (countable_range x))
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (⨆ k, x k) : (⨆ k, x k) ∈ ⋃ n, ⋃₀ V n)
  obtain ⟨W, hw, hW⟩ := mem_sUnion.mp hn
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually (((hv n).1 W hw).1.mem_nhds hW))
  exact hmiss (x k) n W hw (hk k le_rfl) (hk (k + 1) k.le_succ)

/-- TBE-OP-4047. The identity on the countable ordinals is a counterexample. -/
theorem tbe_op_4047 : ¬ FedorchukClosedCMapOntoWidIsCSpace := by
  intro h
  apply not_propertyC
  refine h OmegaOne OmegaOne id inferInstance inferInstance inferInstance weak continuous_id
    (fun S hs ↦ by rwa [image_id]) Function.surjective_id ?_
  intro y U hu
  let z : ↥((id : OmegaOne → OmegaOne) ⁻¹' {y}) := ⟨y, rfl⟩
  have hall (n : ℕ) : univ ∈ U n := by
    obtain ⟨W, hw, hz⟩ := mem_sUnion.mp ((hu n).2.symm ▸ mem_univ z : z ∈ ⋃₀ U n)
    have he : W = univ := eq_univ_of_forall fun x ↦
      (show z = x from Subtype.ext (show x.val = y from x.property).symm) ▸ hz
    exact he ▸ hw
  refine ⟨fun _ ↦ {univ}, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ rfl
    exact ⟨isOpen_univ, _, hall n, Subset.rfl⟩
  · intro A ha B hb hne
    exact (hne ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)).elim
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr
      ⟨0, mem_sUnion.mpr ⟨_, mem_singleton _, mem_univ x⟩⟩

end TopologyByExample.OpenProblems.CountableOrdinals

end
end _Consolidated_003

-- Source: FedorchukDim/AnrExtend.lean
section _Consolidated_004

/-!
# ANR-compacta are absolute neighbourhood extensors for normal spaces

For an ANR-compactum `L` (in the sense of `QagtPartQ1.IsANRCompact`: a nonempty compact metrizable
space with the neighbourhood extension property for closed subsets of metrizable spaces) we prove:

* `exists_retractionData`: `L` embeds as a closed subset of the countable product `ℕ → ℝ`, and the
  embedding has a continuous left inverse defined on an open neighbourhood of its image;
* `exists_retraction_total`: the same left inverse, extended arbitrarily to a total function that
  is continuous on the open neighbourhood;
* `isOpen_segmentSet`: for an open set `O` of `ℕ → ℝ`, the pairs whose joining segment lies in `O`
  form an open set;
* `exists_tietze`: maps from closed subsets of normal spaces into `ℕ → ℝ` extend (Tietze);
* `exists_nhds_extension`: every continuous map from a closed subset of a normal space into `L`
  extends to an open neighbourhood.

This is the standard argument (Tietze's theorem in the cube followed by the neighbourhood
retraction), written in our own words. It is used for V. V. Fedorchuk's dimensions modulo
ANR-compacta (*Questions on dimensions modulo simplicial complexes. I. Finite-dimensional
spaces*, Questions Answers Gen. Topology 28 (2010) 1–25, and *III. Transfinite dimensions*,
same volume, 109–132).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- A compact metrizable space admits a continuous injection into `ℕ → ℝ`. -/
theorem exists_continuous_injective (L : Type) [TopologicalSpace L] [CompactSpace L]
    [MetrizableSpace L] : ∃ e : L → (ℕ → ℝ), Continuous e ∧ Function.Injective e := by
  let _ := metrizableSpaceMetric L
  obtain ⟨f, hf⟩ := exists_embedding_l_infty L
  refine ⟨fun l n => f l n, ?_, ?_⟩
  · exact continuous_pi fun n => (continuous_eval_const n).comp hf.continuous
  · intro a b hab
    apply hf.injective
    ext n
    exact congrFun hab n

/-- **Retraction data** for an ANR-compactum `L`: a continuous injection `e : L → (ℕ → ℝ)`, an
open set `O ⊇ range e` and a continuous `ρ : O → L` with `ρ (e l) = l`. -/
theorem exists_retractionData {L : Type} [TopologicalSpace L] (hL : IsANRCompact L) :
    ∃ e : L → (ℕ → ℝ), Continuous e ∧ Function.Injective e ∧
      ∃ O : Set (ℕ → ℝ), IsOpen O ∧ range e ⊆ O ∧
        ∃ ρ : O → L, Continuous ρ ∧ ∀ (l : L) (h : e l ∈ O), ρ ⟨e l, h⟩ = l := by
  obtain ⟨-, hc, hm, hext⟩ := hL
  obtain ⟨e, he, hinj⟩ := exists_continuous_injective L
  have hce : IsClosedEmbedding e := he.isClosedEmbedding hinj
  let φ := hce.isEmbedding.toHomeomorph
  obtain ⟨O, hO, hsub, ρ, hρ, hρe⟩ :=
    hext (ℕ → ℝ) inferInstance (range e) hce.isClosed_range φ.symm φ.symm.continuous
  refine ⟨e, he, hinj, O, hO, hsub, ρ, hρ, fun l h => ?_⟩
  rw [hρe (e l) (mem_range_self l) h]
  apply φ.injective
  rw [Homeomorph.apply_symm_apply]
  rfl

/-- The retraction of `exists_retractionData` as a total function `r : (ℕ → ℝ) → L`,
continuous on the open set `O ⊇ range e`, with `r (e l) = l`. -/
theorem exists_retraction_total {L : Type} [TopologicalSpace L] (hL : IsANRCompact L) :
    ∃ e : L → (ℕ → ℝ), Continuous e ∧
      ∃ O : Set (ℕ → ℝ), IsOpen O ∧ range e ⊆ O ∧
        ∃ r : (ℕ → ℝ) → L, ContinuousOn r O ∧ ∀ l : L, r (e l) = l := by
  classical
  obtain ⟨e, he, -, O, hO, hsub, ρ, hρ, hρe⟩ := exists_retractionData hL
  obtain ⟨l₀⟩ := hL.1
  let r : (ℕ → ℝ) → L := fun z => if hz : z ∈ O then ρ ⟨z, hz⟩ else l₀
  refine ⟨e, he, O, hO, hsub, r, ?_, fun l => ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have : O.domRestrict r = ρ := by
      funext ⟨z, hz⟩
      change (if hz' : z ∈ O then ρ ⟨z, hz'⟩ else l₀) = ρ ⟨z, hz⟩
      rw [dite_eq_left_of_eq_true (eq_true hz)]
    rw [this]
    exact hρ
  · change (if hz : e l ∈ O then ρ ⟨e l, hz⟩ else l₀) = l
    rw [dite_eq_left_of_eq_true (eq_true (hsub (mem_range_self l)))]
    exact hρe l _

/-- **Segment lemma.** For an open set `O ⊆ ℕ → ℝ`, the set of pairs `(z, z')` such that every
point `(1 - s) • z + s • z'` with `s ∈ [0, 1]` lies in `O` is open. -/
theorem isOpen_segmentSet {O : Set (ℕ → ℝ)} (hO : IsOpen O) :
    IsOpen {p : (ℕ → ℝ) × (ℕ → ℝ) | ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • p.1 + s • p.2 ∈ O} := by
  rw [isOpen_iff_eventually]
  intro p hp
  refine isCompact_Icc.eventually_forall_of_forall_eventually fun s hs => ?_
  have hcont : Continuous fun q : ((ℕ → ℝ) × (ℕ → ℝ)) × ℝ => (1 - q.2) • q.1.1 + q.2 • q.1.2 := by
    fun_prop
  exact hcont.continuousAt.preimage_mem_nhds (hO.mem_nhds (hp s hs))

/-- The segment set contains the diagonal of `O`. -/
theorem mem_segmentSet_self {O : Set (ℕ → ℝ)} {z : ℕ → ℝ} (hz : z ∈ O) :
    ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • z + s • z ∈ O := by
  intro s _
  rwa [← add_smul, sub_add_cancel, one_smul]

/-- **Tietze extension into `ℕ → ℝ`.** A continuous map from a closed subset of a normal space into
`ℕ → ℝ` extends to a continuous map on the whole space. -/
theorem exists_tietze {X : Type} [TopologicalSpace X] [NormalSpace X] {A : Set X}
    (hA : IsClosed A) (φ : A → (ℕ → ℝ)) (hφ : Continuous φ) :
    ∃ q : X → (ℕ → ℝ), Continuous q ∧ ∀ a : A, q a = φ a := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hA ⟨φ, hφ⟩
  refine ⟨g, g.continuous, fun a => ?_⟩
  exact DFunLike.congr_fun hg a

/-- **ANR-compacta are absolute neighbourhood extensors for normal spaces.** A continuous map from
a closed subset `A` of a normal space into an ANR-compactum extends continuously to an open
neighbourhood of `A`. -/
theorem exists_nhds_extension {L : Type} [TopologicalSpace L]
    (hL : TopologyByExample.OpenProblems.QagtPartQ1.IsANRCompact L)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {A : Set X} (hA : IsClosed A)
    (f : A → L) (hf : Continuous f) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ ∃ h : V → L, Continuous h ∧
      ∀ (x : X) (hx : x ∈ A) (hv : x ∈ V), h ⟨x, hv⟩ = f ⟨x, hx⟩ := by
  obtain ⟨e, he, -, O, hO, hsub, ρ, hρ, hρe⟩ := exists_retractionData hL
  obtain ⟨q, hq, hqA⟩ := exists_tietze hA (e ∘ f) (he.comp hf)
  refine ⟨q ⁻¹' O, hO.preimage hq, fun x hx => ?_, fun x => ρ ⟨q x, x.property⟩, ?_, ?_⟩
  · have : q x = e (f ⟨x, hx⟩) := hqA ⟨x, hx⟩
    simp only [mem_preimage, this]
    exact hsub (mem_range_self _)
  · exact hρ.comp ((hq.comp continuous_subtypeVal).subtype_mk _)
  · intro x hx hv
    have : q x = e (f ⟨x, hx⟩) := hqA ⟨x, hx⟩
    have key : ∀ (z : ℕ → ℝ) (hz : z ∈ O), z = e (f ⟨x, hx⟩) → ρ ⟨z, hz⟩ = f ⟨x, hx⟩ := by
      rintro _ hz rfl
      exact hρe _ hz
    exact key _ _ this

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_004

-- Source: FedorchukDim/LWid.lean
section _Consolidated_005

/-!
# Neighbourhood extensions and finite inessential subsequences

Two lemmas about the weak infinite-dimensionality predicates of
`TopologyByExample.OpenProblems.QagtPartQ1`, used for TBE-OP-4735.

* `exists_open_extension_of_isLWid`: if `X` is `L`-wid, then every continuous map from a closed
  subset `F ⊆ X` into `L` extends continuously over an open neighbourhood of `F`. This is the
  `L`-wid condition applied to the constant sequence; when the subsequence it returns is empty, `X`
  itself is empty.
* `isInessentialPCSeq_of_isSmirnovWid`: in a Smirnov weakly infinite-dimensional space, a
  sequence of partial maps `f n : F n → M n` with nonempty targets, each of which extends over an
  open neighbourhood `W n` of `F n`, has a finite inessential subsequence. One applies the
  Smirnov condition to the pairs `(F n, (W n)ᶜ)` and pastes the extension on the first partition
  set with a constant map on the second.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- In an `L`-wid space, every continuous map from a closed subset into `L` extends continuously
over an open neighbourhood of that subset. -/
theorem exists_open_extension_of_isLWid {L : Type} [TopologicalSpace L] {X : Type}
    [TopologicalSpace X] (h : IsLWid L X) {F : Set X} (hF : IsClosed F) {f : ↥F → L}
    (hf : Continuous f) :
    ∃ W : Set X, IsOpen W ∧ F ⊆ W ∧ ∃ g : ↥W → L, Continuous g ∧
      ∀ (x : X) (hx : x ∈ F) (hw : x ∈ W), g ⟨x, hw⟩ = f ⟨x, hx⟩ := by
  obtain ⟨k, idx, -, U, hU, hcov, hext⟩ := h.2.2 (fun _ => F) (fun _ => f) (fun _ => ⟨hF, hf⟩)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have hX : IsEmpty X := ⟨fun x => by
      have hx : x ∈ ⋃ i, U i := hcov ▸ mem_univ x
      simp only [iUnion_of_empty, mem_empty_iff_false] at hx⟩
    refine ⟨univ, isOpen_univ, subset_univ _, fun x => isEmptyElim x.val, ?_,
      fun x => isEmptyElim x⟩
    exact continuous_def.2 fun s _ => by
      rw [Set.eq_empty_of_isEmpty (_ ⁻¹' s)]
      exact isOpen_empty
  · obtain ⟨g, hg, hgf⟩ := hext ⟨0, hk⟩
    exact ⟨U ⟨0, hk⟩, (hU _).1, (hU _).2, g, hg, hgf⟩

/-- In a Smirnov weakly infinite-dimensional space, a sequence of partial continuous maps
`f n : F n → M n` on closed sets, with nonempty targets, each of which extends continuously over
an open neighbourhood of `F n`, has a finite inessential subsequence. -/
theorem isInessentialPCSeq_of_isSmirnovWid {X : Type} [TopologicalSpace X]
    (hS : IsSmirnovWid X) {M : ℕ → Type} [tM : ∀ n, TopologicalSpace (M n)]
    (hne : ∀ n, Nonempty (M n)) (F : ℕ → Set X) (f : ∀ n, ↥(F n) → M n)
    (hF : ∀ n, IsClosed (F n))
    (hext : ∀ n, ∃ W : Set X, IsOpen W ∧ F n ⊆ W ∧ ∃ g : ↥W → M n, Continuous g ∧
      ∀ (x : X) (hx : x ∈ F n) (hw : x ∈ W), g ⟨x, hw⟩ = f n ⟨x, hx⟩) :
    ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧
      IsInessentialPCSeq (fun j => M (idx j)) (fun j => tM (idx j))
        (fun j => F (idx j)) (fun j => f (idx j)) := by
  choose W hWo hFW h hhc hhf using hext
  obtain ⟨k, idx, hinj, U, V, hUV, hempty⟩ := hS.2.2 F (fun n => (W n)ᶜ)
    (fun n => ⟨hF n, (hWo n).isClosed_compl, Set.disjoint_compl_right_iff_subset.2 (hFW n)⟩)
  refine ⟨k, idx, hinj, fun j => U j ∪ V j,
    fun j => ⟨(hUV j).1.union (hUV j).2.1, (hUV j).2.2.2.1.trans subset_union_left⟩, ?_,
    fun j => ?_⟩
  · refine eq_univ_of_forall fun x => ?_
    by_contra hx
    simp only [mem_iUnion, not_exists] at hx
    have hx' : x ∈ ⋂ j, (U j ∪ V j)ᶜ := mem_iInter.2 hx
    rw [hempty] at hx'
    exact hx'
  · obtain ⟨hUo, hVo, hdisj, -, hVW⟩ := hUV j
    set n := idx j
    have hUW : U j ⊆ W n := fun x hx => by
      by_contra hxW
      exact hdisj.notMem_of_mem_left hx (hVW hxW)
    let p : M n := (hne n).some
    classical
    let H : X → M n := fun y => if hy : y ∈ W n then h n ⟨y, hy⟩ else p
    have hH : ContinuousOn H (W n) := by
      rw [continuousOn_iff_continuous_domRestrict]
      refine (hhc n).congr fun y => ?_
      change h n y = (if hy : y.val ∈ W n then h n ⟨y.val, hy⟩ else p)
      rw [dite_eq_left y.property]
    refine ⟨fun x => if x.val ∈ U j then H x.val else p, ?_, fun x hx hu => ?_⟩
    · refine continuous_iff_continuousAt.2 fun x => ?_
      by_cases hxU : x.val ∈ U j
      · have hnhds : {y : ↥(U j ∪ V j) | y.val ∈ U j} ∈ 𝓝 x :=
          (hUo.preimage continuous_subtypeVal).mem_nhds hxU
        refine ContinuousAt.congr (f := fun y : ↥(U j ∪ V j) => H y.val) ?_
          (Filter.eventuallyEq_of_mem hnhds fun y hy => ?_)
        · exact (hH.continuousAt ((hWo n).mem_nhds (hUW hxU))).comp
            continuous_subtypeVal.continuousAt
        · exact (ite_eq_left hy).symm
      · have hxV : x.val ∈ V j := x.property.resolve_left hxU
        have hnhds : {y : ↥(U j ∪ V j) | y.val ∈ V j} ∈ 𝓝 x :=
          (hVo.preimage continuous_subtypeVal).mem_nhds hxV
        refine ContinuousAt.congr (continuousAt_const (y := p))
          (Filter.eventuallyEq_of_mem hnhds fun y hy => ?_)
        exact (ite_eq_right (hdisj.notMem_of_mem_right hy)).symm
    · have hxU : x ∈ U j := (hUV j).2.2.2.1 hx
      change (if x ∈ U j then H x else p) = f n ⟨x, hx⟩
      rw [ite_eq_left hxU]
      change (if hy : x ∈ W n then h n ⟨x, hy⟩ else p) = f n ⟨x, hx⟩
      rw [dite_eq_left (hUW hxU)]
      exact hhf n x hx _

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_005

-- Source: TbeOp0950.lean
section _Consolidated_006

/-!
# TBE-OP-0950: a compact space whose `G_δ`-modification has Lindelöf degree `> 𝔠`

F. D. Tall (*Questions Answers Gen. Topology* 29 (2011), Problem 8.1) asks whether the Lindelöf
degree of the topology generated by the `G_δ` subsets of a Lindelöf space can exceed `2^{ℵ₀}`, and
whether there is such an example in ZFC. As printed, the question is answered by a classical
compact example; nothing is claimed here about stronger variants (for instance, spaces whose
points are `G_δ`).

S. Spadaro and P. Szeptycki, *`G_δ` covers of compact spaces*, Acta Math. Hungar. 154 (2018),
252–263 (arXiv:1605.05630), Theorem 1 (p. 4 of the arXiv version), state that the `G_δ`
topology on `(2^ω)^{𝔠⁺}` has Lindelöf degree `𝔠⁺`, describing it as a known result; the arXiv
version (v2) was read.
Here the Cantor space `C = ℕ → Bool` is raised to the power `Set C` (which replaces `𝔠⁺`), and
the open cover of the `G_δ` topology is by the sets `{x | x i = x j}` with `i ≠ j`, which cover
by Cantor's theorem. This cover is a simplification of the cover by non-injective countable
partial functions used by Spadaro and Szeptycki; the simplification was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by
Lean. A subfamily of at most `𝔠` of these sets mentions at most `𝔠` coordinates, and a point that
is injective on those coordinates lies in none of them. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0950

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- The Cantor space `ℕ → Bool`. -/
abbrev C : Type := ℕ → Bool

/-- The product `C ^ (Set C)`, with the product topology. -/
abbrev X : Type := Set C → C

/-- The set of points of `X` whose coordinates `i` and `j` agree. -/
def E (i j : Set C) : Set X := {x | x i = x j}

/-- The set `E i j` is a `G_δ` set: it is the intersection over `n` of the clopen sets where the
`n`-th bits of the coordinates `i` and `j` agree. -/
theorem isGδ_E (i j : Set C) : IsGδ (E i j) := by
  have : E i j = ⋂ n : ℕ, {x : X | x i n = x j n} := by
    ext x
    simp only [E, mem_iInter]
    exact funext_iff
  rw [this]
  refine IsGδ.iInter_of_isOpen fun n => ?_
  have hc : Continuous fun x : X => (x i n, x j n) := by fun_prop
  exact (isOpen_discrete {p : Bool × Bool | p.1 = p.2}).preimage hc

/-- The cover of `X` by the sets `E i j` with `i ≠ j`. -/
def cover : Set (Set X) := {V | ∃ i j, i ≠ j ∧ V = E i j}

/-- Every member of `cover` is open in the `G_δ`-modification topology. -/
theorem isOpen_of_mem_cover {V : Set X} (hV : V ∈ cover) : @IsOpen X (gDeltaTopology X) V := by
  obtain ⟨i, j, -, rfl⟩ := hV
  exact TopologicalSpace.isOpen_generateFrom_of_mem (isGδ_E i j)

/-- The sets `E i j` with `i ≠ j` cover `X`, since no map `Set C → C` is injective. -/
theorem sUnion_cover : ⋃₀ cover = univ := by
  refine eq_univ_of_forall fun x => ?_
  have h := Function.cantor_injective x
  simp only [Function.Injective, not_forall] at h
  obtain ⟨i, j, hij, hne⟩ := h
  exact ⟨E i j, ⟨i, j, hne, rfl⟩, hij⟩

/-- The Cantor space has cardinality `𝔠`. -/
theorem mk_C : #C = 𝔠 := by
  simp only [C, Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
      Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
      Cardinal.two_power_aleph0]

/-- No subfamily of `cover` of cardinality at most `𝔠` covers `X`. -/
theorem not_small_subcover (𝒱 : Set (Set X)) (h𝒱 : 𝒱 ⊆ cover) (hcard : #𝒱 ≤ 𝔠) :
    ⋃₀ 𝒱 ≠ univ := by
  intro hU
  have hpair : ∀ V : 𝒱, ∃ p : Set C × Set C, p.1 ≠ p.2 ∧ (V : Set X) = E p.1 p.2 := by
    intro V
    obtain ⟨i, j, hij, hV⟩ := h𝒱 V.property
    exact ⟨(i, j), hij, hV⟩
  choose f hf using hpair
  let g : 𝒱 ⊕ 𝒱 → Set C := Sum.elim (fun V => (f V).1) (fun V => (f V).2)
  have hJ : #(range g) ≤ #C := by
    calc #(range g) ≤ #(𝒱 ⊕ 𝒱) := Cardinal.mk_range_le
      _ = #𝒱 + #𝒱 := Cardinal.mk_sum _ _ |>.trans (by simp only [Cardinal.lift_eq_id, id_eq])
      _ ≤ 𝔠 + 𝔠 := add_le_add hcard hcard
      _ = #C := by rw [Cardinal.continuum_add_self, mk_C]
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp hJ
  classical
  let x : X := fun i => if h : i ∈ range g then e ⟨i, h⟩ else fun _ => false
  have hx : x ∈ ⋃₀ 𝒱 := hU ▸ mem_univ x
  obtain ⟨V, hV, hxV⟩ := hx
  have h1 : (f ⟨V, hV⟩).1 ∈ range g := ⟨Sum.inl ⟨V, hV⟩, rfl⟩
  have h2 : (f ⟨V, hV⟩).2 ∈ range g := ⟨Sum.inr ⟨V, hV⟩, rfl⟩
  have hxE : x ∈ E (f ⟨V, hV⟩).1 (f ⟨V, hV⟩).2 := (hf ⟨V, hV⟩).2 ▸ hxV
  have hx1 : x (f ⟨V, hV⟩).1 = e ⟨_, h1⟩ := dite_eq_left_of_eq_true (eq_true h1)
  have hx2 : x (f ⟨V, hV⟩).2 = e ⟨_, h2⟩ := dite_eq_left_of_eq_true (eq_true h2)
  have heq : e ⟨_, h1⟩ = e ⟨_, h2⟩ := hx1.symm.trans (hxE.trans hx2)
  exact (hf ⟨V, hV⟩).1 (congrArg Subtype.val (e.injective heq))

/-- The `G_δ`-modification of `X` has Lindelöf degree strictly greater than `𝔠`. -/
theorem continuum_lt_topLindelofDegree :
    𝔠 < @topLindelofDegree X (gDeltaTopology X) := by
  let _ := gDeltaTopology X
  set S : Set Cardinal := {κ | ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ} with hS
  have hne : S.Nonempty := ⟨#(Set X), fun 𝒰 _ h𝒰 => ⟨𝒰, subset_rfl, Cardinal.mk_set_le 𝒰, h𝒰⟩⟩
  have hmem : sInf S ∈ S := csInf_mem hne
  rw [topLindelofDegree, ← hS]
  by_contra hle
  push Not at hle
  obtain ⟨𝒱, h𝒱, hcard, hU⟩ := hmem cover (fun _ hV => isOpen_of_mem_cover hV) sUnion_cover
  exact not_small_subcover 𝒱 h𝒱 (hcard.trans hle) hU

end TopologyByExample.OpenProblems.Solutions.TbeOp0950

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0950


/-- **TBE-OP-0950 is proved.** The compact Hausdorff space `(ℕ → Bool) ^ Set (ℕ → Bool)` is
regular, `T₁` and Lindelöf, and its `G_δ`-modification has Lindelöf degree greater than `𝔠`. -/
theorem proved : QagtPartQ1.TallLindelofGDeltaModificationDegreeGtCZfc :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, continuum_lt_topLindelofDegree⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0950

end
end _Consolidated_006

-- Source: TbeOp3655.lean
section _Consolidated_007

/-!
# TBE-OP-3655: Every indecomposable compact Hausdorff continuum is an Alexandroff `𝒦`-manifold

We prove `QagtPartQ1.TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold`
(V. Todorov & V. Valov, QAGT 30(2), Question 3.4 (part 2), p. 7): every (not necessarily
metrizable) indecomposable compact Hausdorff continuum `X` is an Alexandroff manifold with respect
to the class of connected compact Hausdorff spaces.

## Proof overview

Let `A, B ⊆ X` be disjoint closed sets with nonempty interiors (`a ∈ int A`, `b ∈ int B`).
Suppose toward a contradiction that every finite open cover `ω` of `X` admits a partition `P_ω`
between `A` and `B` (`X \ P_ω = U_ω ⊔ V_ω` with `A ⊆ U_ω`, `B ⊆ V_ω`), a compact Hausdorff
connected space `Y_ω`, and an `ω`-map `g_ω : P_ω → Y_ω`.

Set `K_ω := U_ω ∪ P_ω = V_ωᶜ` and `L_ω := V_ω ∪ P_ω = U_ωᶜ`.
1. **Local `ω`-connectedness:** For any disjoint closed `C, D ⊆ X` with `K_ω ⊆ C ∪ D` meeting both
   `C` and `D`, some `W ∈ ω` meets both `C` and `D` (otherwise `g_ω(P_ω ∩ C)` and `g_ω(P_ω ∩ D)`
   would be disjoint closed sets covering the connected space `Y_ω`, forcing e.g. `P_ω ∩ D = ∅`,
   whence `K_ω ∩ D = U_ω ∩ Cᶜ` would be a nonempty proper clopen subset of connected `X`).
2. **Ultrafilter limits:** Extend the refinement tails on the directed set `Ω` of finite open
   covers of `X` to an ultrafilter `ℱ`, and define the topological limits `K, L` of `K_ω, L_ω`
   along `ℱ`. Then `K` and `L` are closed (hence compact), cover `X`, are nonempty and proper
   (`a ∈ K \ L`, `b ∈ L \ K`), satisfy open-neighborhood capture by compactness of `Gᶜ`, and are
   connected (any separation lifts by normality to a 2-element open cover `ω₀` contradicting (1)).
3. Thus `X = K ∪ L` is a union of two proper subcontinua, contradicting indecomposability of `X`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3655

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-- A finite open cover of `X`. -/
abbrev FinOpenCover (X : Type) [TopologicalSpace X] : Type :=
  {ω : Set (Set X) // ω.Finite ∧ (∀ U ∈ ω, IsOpen U) ∧ ⋃₀ ω = univ}

/-- Refinement preorder on finite open covers of `X`. -/
def Refines {X : Type} [TopologicalSpace X] (ω₂ ω₁ : FinOpenCover X) : Prop :=
  ∀ W ∈ ω₂.val, ∃ W' ∈ ω₁.val, W ⊆ W'

lemma refines_refl {X : Type} [TopologicalSpace X] (ω : FinOpenCover X) : Refines ω ω :=
  fun W hW ↦ ⟨W, hW, subset_rfl⟩

lemma refines_trans {X : Type} [TopologicalSpace X] {ω₁ ω₂ ω₃ : FinOpenCover X}
    (h₁₂ : Refines ω₁ ω₂) (h₂₃ : Refines ω₂ ω₃) : Refines ω₁ ω₃ := by
  intro W hW
  obtain ⟨W', hW', hsub'⟩ := h₁₂ W hW
  obtain ⟨W'', hW'', hsub''⟩ := h₂₃ W' hW'
  exact ⟨W'', hW'', hsub'.trans hsub''⟩

/-- The trivial one-element cover `{univ}`. -/
def topCover (X : Type) [TopologicalSpace X] : FinOpenCover X :=
  ⟨{univ}, finite_singleton univ, fun _ h ↦ h ▸ isOpen_univ, sUnion_singleton univ⟩

/-- Common refinement of two finite open covers. -/
def commonRefinement {X : Type} [TopologicalSpace X]
    (ω₁ ω₂ : FinOpenCover X) : FinOpenCover X :=
  ⟨Set.image2 (· ∩ ·) ω₁.val ω₂.val,
    ω₁.property.1.image2 (· ∩ ·) ω₂.property.1,
    by
      rintro _ ⟨U, hU, V, hV, rfl⟩
      exact (ω₁.property.2.1 U hU).inter (ω₂.property.2.1 V hV),
    by
      ext x
      simp only [mem_sUnion, mem_image2, mem_univ, iff_true]
      have hx₁ : x ∈ ⋃₀ ω₁.val := by rw [ω₁.property.2.2]; trivial
      have hx₂ : x ∈ ⋃₀ ω₂.val := by rw [ω₂.property.2.2]; trivial
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx₁
      obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx₂
      exact ⟨U ∩ V, ⟨U, hU, V, hV, rfl⟩, hxU, hxV⟩⟩

lemma commonRefinement_left {X : Type} [TopologicalSpace X] (ω₁ ω₂ : FinOpenCover X) :
    Refines (commonRefinement ω₁ ω₂) ω₁ := by
  rintro _ ⟨U, hU, _, _, rfl⟩
  exact ⟨U, hU, inter_subset_left⟩

lemma commonRefinement_right {X : Type} [TopologicalSpace X] (ω₁ ω₂ : FinOpenCover X) :
    Refines (commonRefinement ω₁ ω₂) ω₂ := by
  rintro _ ⟨_, _, V, hV, rfl⟩
  exact ⟨V, hV, inter_subset_right⟩

/-- The filter basis of refinement tails on `FinOpenCover X`. -/
def tailBasis (X : Type) [TopologicalSpace X] : FilterBasis (FinOpenCover X) where
  sets := range fun ω₀ : FinOpenCover X ↦ {ω : FinOpenCover X | Refines ω ω₀}
  nonempty := ⟨_, ⟨topCover X, rfl⟩⟩
  inter_sets := by
    rintro _ _ ⟨ω₁, rfl⟩ ⟨ω₂, rfl⟩
    refine ⟨{ω | Refines ω (commonRefinement ω₁ ω₂)}, ⟨commonRefinement ω₁ ω₂, rfl⟩, ?_⟩
    intro ω hω
    exact ⟨refines_trans hω (commonRefinement_left ω₁ ω₂),
      refines_trans hω (commonRefinement_right ω₁ ω₂)⟩

/-- The filter of refinement tails on `FinOpenCover X`. -/
def tailFilter (X : Type) [TopologicalSpace X] : Filter (FinOpenCover X) :=
  (tailBasis X).filter

lemma tailFilter_neBot (X : Type) [TopologicalSpace X] : (tailFilter X).NeBot := by
  rw [tailFilter, (tailBasis X).hasBasis.neBot_iff]
  rintro _ ⟨ω₀, rfl⟩
  exact ⟨ω₀, refines_refl ω₀⟩

lemma mem_tailFilter {X : Type} [TopologicalSpace X] (ω₀ : FinOpenCover X) :
    {ω : FinOpenCover X | Refines ω ω₀} ∈ tailFilter X :=
  FilterBasis.mem_filter_of_mem (tailBasis X) ⟨ω₀, rfl⟩

/-- Local `ω`-connectedness of `K = U ∪ P` when `P` separates `U` from `V` and admits an `ω`-map
onto a compact Hausdorff connected space `Y`. -/
lemma exists_mem_cover_meeting_both {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X]
    {ω : Set (Set X)} {P U V : Set X}
    (hPc : IsClosed P) (hUo : IsOpen U) (hVo : IsOpen V)
    (hUVdisj : Disjoint U V) (hUVcov : U ∪ V = Pᶜ)
    {Y : Type} [TopologicalSpace Y] [T2Space Y] [ConnectedSpace Y]
    {g : ↥P → Y} (hg : IsOmegaMap ω P g)
    {C D : Set X} (hCc : IsClosed C) (hDc : IsClosed D) (hCDdisj : Disjoint C D)
    (hKsub : U ∪ P ⊆ C ∪ D) (hKC : ((U ∪ P) ∩ C).Nonempty) (hKD : ((U ∪ P) ∩ D).Nonempty) :
    ∃ W ∈ ω, (W ∩ C).Nonempty ∧ (W ∩ D).Nonempty := by
  by_contra hno
  push Not at hno
  have hPsub : P ⊆ C ∪ D := subset_union_right.trans hKsub
  let PC : Set ↥P := Subtype.val ⁻¹' C
  let PD : Set ↥P := Subtype.val ⁻¹' D
  let EC : Set Y := g '' PC
  let ED : Set Y := g '' PD
  have _ : CompactSpace ↥P := isCompact_iff_compactSpace.mp hPc.isCompact
  have hECc : IsClosed EC := ((hCc.preimage continuous_subtypeVal).isCompact.image hg.1).isClosed
  have hEDc : IsClosed ED := ((hDc.preimage continuous_subtypeVal).isCompact.image hg.1).isClosed
  have hEcov : EC ∪ ED = univ := by
    ext y
    simp only [mem_union, mem_univ, iff_true]
    obtain ⟨p, rfl⟩ := hg.2.1 y
    rcases hPsub p.property with hpC | hpD
    · exact Or.inl ⟨p, hpC, rfl⟩
    · exact Or.inr ⟨p, hpD, rfl⟩
  have hEdisj : Disjoint EC ED := by
    rw [Set.disjoint_left]
    rintro y ⟨p₁, hp₁C, rfl⟩ ⟨p₂, hp₂D, hp₂eq⟩
    obtain ⟨W, hWω, hWsub⟩ := hg.2.2 (g p₁)
    have hp₁W : p₁.val ∈ W := hWsub ⟨p₁, rfl, rfl⟩
    have hp₂W : p₂.val ∈ W := hWsub ⟨p₂, hp₂eq, rfl⟩
    have hmem : p₂.val ∈ W ∩ D := ⟨hp₂W, hp₂D⟩
    rw [hno W hWω ⟨p₁.val, hp₁W, hp₁C⟩] at hmem
    exact hmem
  have hKclosed : IsClosed (U ∪ P) := by
    have heq : U ∪ P = Vᶜ := by
      ext x
      constructor
      · rintro (hxU | hxP) hxV
        · exact Set.disjoint_left.mp hUVdisj hxU hxV
        · have hxUV : x ∈ U ∪ V := Or.inr hxV
          rw [hUVcov] at hxUV
          exact hxUV hxP
      · intro hxV
        by_cases hxP : x ∈ P
        · exact Or.inr hxP
        · have hxUV : x ∈ U ∪ V := by rw [hUVcov]; exact hxP
          exact Or.inl (hxUV.resolve_right hxV)
    rw [heq]
    exact hVo.isClosed_compl
  have hclopen_empty : ∀ {A B : Set X}, IsClosed A → IsClosed B → Disjoint A B →
      U ∪ P ⊆ A ∪ B → ((U ∪ P) ∩ A).Nonempty → ((U ∪ P) ∩ B).Nonempty →
      P ∩ B ≠ ∅ := by
    intro A B hAc hBc hABdisj hsub hKA hKB hPBempty
    let M : Set X := (U ∪ P) ∩ B
    have hMc : IsClosed M := hKclosed.inter hBc
    have hMeq : M = U ∩ Aᶜ := by
      ext x
      constructor
      · rintro ⟨hxU | hxP, hxB⟩
        · exact ⟨hxU, fun hxA ↦ Set.disjoint_left.mp hABdisj hxA hxB⟩
        · exact False.elim (by
            have : x ∈ P ∩ B := ⟨hxP, hxB⟩
            rw [hPBempty] at this
            exact this)
      · rintro ⟨hxU, hxA⟩
        have hxAB : x ∈ A ∪ B := hsub (Or.inl hxU)
        exact ⟨Or.inl hxU, hxAB.resolve_left hxA⟩
    have hMo : IsOpen M := by
      rw [hMeq]
      exact hUo.inter hAc.isOpen_compl
    rcases isClopen_iff.mp ⟨hMc, hMo⟩ with hMempty | hMuniv
    · obtain ⟨x, hx⟩ := hKB
      have hxM : x ∈ M := hx
      rw [hMempty] at hxM
      exact hxM
    · obtain ⟨x, hxK, hxA⟩ := hKA
      have hxM : x ∈ M := by rw [hMuniv]; trivial
      exact Set.disjoint_left.mp hABdisj hxA hxM.2
  have hclopenEC : IsClopen EC := by
    refine ⟨hECc, ?_⟩
    have hcompl : ECᶜ = ED := by
      ext y
      constructor
      · intro hy
        have : y ∈ EC ∪ ED := by rw [hEcov]; trivial
        exact this.resolve_left hy
      · intro hyD hyC
        exact Set.disjoint_left.mp hEdisj hyC hyD
    rw [← isClosed_compl_iff, hcompl]
    exact hEDc
  rcases isClopen_iff.mp hclopenEC with hECempty | hECuniv
  · apply hclopen_empty hDc hCc hCDdisj.symm (by rw [union_comm D C]; exact hKsub) hKD hKC
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hxP hxC
    have hgx : g ⟨x, hxP⟩ ∈ EC := ⟨⟨x, hxP⟩, hxC, rfl⟩
    rw [hECempty] at hgx
    exact hgx
  · apply hclopen_empty hCc hDc hCDdisj hKsub hKC hKD
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hxP hxD
    have hgxD : g ⟨x, hxP⟩ ∈ ED := ⟨⟨x, hxP⟩, hxD, rfl⟩
    have hgxC : g ⟨x, hxP⟩ ∈ EC := by rw [hECuniv]; trivial
    exact Set.disjoint_left.mp hEdisj hgxC hgxD

/-- Topological limit of a family of sets `S : FinOpenCover X → Set X` along an ultrafilter `ℱ`. -/
def ulim {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    (S : FinOpenCover X → Set X) : Set X :=
  {x : X | ∀ O : Set X, IsOpen O → x ∈ O → {ω | (S ω ∩ O).Nonempty} ∈ ℱ}

lemma isClosed_ulim {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    (S : FinOpenCover X → Set X) : IsClosed (ulim ℱ S) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [ulim, mem_compl_iff, mem_ofPred_eq] at hx
  push Not at hx
  obtain ⟨O, hOo, hxO, hnot⟩ := hx
  refine ⟨O, fun y hyO hyK ↦ hnot (hyK O hOo hyO), hOo, hxO⟩

lemma ulim_union_eq_univ {X : Type} [TopologicalSpace X] (ℱ : Ultrafilter (FinOpenCover X))
    {S₁ S₂ : FinOpenCover X → Set X} (hcov : ∀ ω, S₁ ω ∪ S₂ ω = univ) :
    ulim ℱ S₁ ∪ ulim ℱ S₂ = univ := by
  ext x
  simp only [mem_union, mem_univ, iff_true]
  by_contra hneither
  rcases not_or.mp hneither with ⟨h₁, h₂⟩
  simp only [ulim, mem_ofPred_eq] at h₁ h₂
  push Not at h₁ h₂
  obtain ⟨O₁, hO₁o, hxO₁, hnot₁⟩ := h₁
  obtain ⟨O₂, hO₂o, hxO₂, hnot₂⟩ := h₂
  have hc₁ : {ω | (S₁ ω ∩ O₁).Nonempty}ᶜ ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot₁
  have hc₂ : {ω | (S₂ ω ∩ O₂).Nonempty}ᶜ ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot₂
  obtain ⟨ω, hω₁, hω₂⟩ := Ultrafilter.nonempty_of_mem (ℱ.inter_mem hc₁ hc₂)
  have hx : x ∈ S₁ ω ∪ S₂ ω := by rw [hcov ω]; trivial
  rcases hx with hx₁ | hx₂
  · exact hω₁ ⟨x, hx₁, hxO₁⟩
  · exact hω₂ ⟨x, hx₂, hxO₂⟩

/-- Open-neighborhood capture: in a compact space, any open set `G ⊇ ulim ℱ S` contains `S ω` for
`ℱ`-many `ω`. -/
lemma eventually_subset_of_ulim_subset {X : Type} [TopologicalSpace X] [CompactSpace X]
    (ℱ : Ultrafilter (FinOpenCover X)) {S : FinOpenCover X → Set X}
    {G : Set X} (hGo : IsOpen G) (hsub : ulim ℱ S ⊆ G) :
    {ω | S ω ⊆ G} ∈ ℱ := by
  by_contra hnot
  have hT : {ω | ¬ S ω ⊆ G} ∈ ℱ := ℱ.compl_mem_iff_notMem.mpr hnot
  have hTne : {ω | ¬ S ω ⊆ G}.Nonempty := Ultrafilter.nonempty_of_mem hT
  obtain ⟨ω₀, hω₀⟩ := hTne
  have hex₀ : ∃ x : X, x ∈ S ω₀ ∧ x ∉ G := by
    by_contra hall
    push Not at hall
    exact hω₀ hall
  obtain ⟨x₀, _, hx₀G⟩ := hex₀
  have hpick : ∀ ω : FinOpenCover X, ∃ x : X, x ∉ G ∧ (¬ S ω ⊆ G → x ∈ S ω) := by
    intro ω
    by_cases h : ¬ S ω ⊆ G
    · have hex : ∃ x : X, x ∈ S ω ∧ x ∉ G := by
        by_contra hall
        push Not at hall
        exact h hall
      obtain ⟨x, hxS, hxG⟩ := hex
      exact ⟨x, hxG, fun _ ↦ hxS⟩
    · exact ⟨x₀, hx₀G, fun h' ↦ False.elim (h h')⟩
  choose φ hφG hφS using hpick
  have hcomp : IsCompact Gᶜ := hGo.isClosed_compl.isCompact
  have hmemGc : Gᶜ ∈ ℱ.map φ := by
    change φ ⁻¹' Gᶜ ∈ ℱ
    exact Filter.mem_of_superset Filter.univ_mem fun ω _ ↦ hφG ω
  obtain ⟨x, hxGc, hle⟩ := hcomp.ultrafilter_le_nhds (ℱ.map φ) (Filter.le_principal_iff.mpr hmemGc)
  have hxUlim : x ∈ ulim ℱ S := by
    intro O hOo hxO
    have hOmem : φ ⁻¹' O ∈ ℱ := hle (hOo.mem_nhds hxO)
    refine Filter.mem_of_superset (ℱ.inter_mem hT hOmem) ?_
    rintro ω ⟨hωT, hωO⟩
    exact ⟨φ ω, hφS ω hωT, hωO⟩
  exact hxGc (hsub hxUlim)

/-- Connectedness of `ulim ℱ S` when every `S ω` is `ω`-connected and `ℱ` extends `tailFilter X`. -/
lemma isConnected_ulim {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (ℱ : Ultrafilter (FinOpenCover X))
    (hℱtail : ∀ ω₀ : FinOpenCover X, {ω | Refines ω ω₀} ∈ ℱ)
    {S : FinOpenCover X → Set X} (hne : (ulim ℱ S).Nonempty)
    (hωconn : ∀ ω : FinOpenCover X, ∀ C D : Set X,
      IsClosed C → IsClosed D → Disjoint C D →
      S ω ⊆ C ∪ D → (S ω ∩ C).Nonempty → (S ω ∩ D).Nonempty →
      ∃ W ∈ ω.val, (W ∩ C).Nonempty ∧ (W ∩ D).Nonempty) :
    IsConnected (ulim ℱ S) := by
  refine ⟨hne, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro C D hCc hDc hKsub hKdisj
  by_contra hnot
  rcases not_or.mp hnot with ⟨hnotC, hnotD⟩
  have hKCne : (ulim ℱ S ∩ C).Nonempty := by
    by_contra hempty
    apply hnotD
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact False.elim (hempty ⟨x, hxK, hxC⟩)
    · exact hxD
  have hKDne : (ulim ℱ S ∩ D).Nonempty := by
    by_contra hempty
    apply hnotC
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact hxC
    · exact False.elim (hempty ⟨x, hxK, hxD⟩)
  let C' : Set X := ulim ℱ S ∩ C
  let D' : Set X := ulim ℱ S ∩ D
  have hC'c : IsClosed C' := (isClosed_ulim ℱ S).inter hCc
  have hD'c : IsClosed D' := (isClosed_ulim ℱ S).inter hDc
  have hC'D'disj : Disjoint C' D' := by
    rw [Set.disjoint_left]
    intro x hxC' hxD'
    have hx : x ∈ ulim ℱ S ∩ (C ∩ D) := ⟨hxC'.1, hxC'.2, hxD'.2⟩
    rw [hKdisj] at hx
    exact hx
  obtain ⟨GC, GD, hGCo, hGDo, hC'GC, hD'GD, hGdisj⟩ := normal_separation hC'c hD'c hC'D'disj
  obtain ⟨HC, hHCo, hC'HC, hclHC⟩ := normal_exists_closure_subset hC'c hGCo hC'GC
  obtain ⟨HD, hHDo, hD'HD, hclHD⟩ := normal_exists_closure_subset hD'c hGDo hD'GD
  have hclDisj : Disjoint (closure HC) (closure HD) :=
    hGdisj.mono hclHC hclHD
  let ω₀ : FinOpenCover X :=
    ⟨{(closure HC)ᶜ, (closure HD)ᶜ},
      (finite_singleton _).insert _,
      by
        rintro W (rfl | h)
        · exact isClosed_closure.isOpen_compl
        · rw [mem_singleton_iff.mp h]; exact isClosed_closure.isOpen_compl,
      by
        ext x
        simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true]
        by_cases hx : x ∈ closure HC
        · exact ⟨(closure HD)ᶜ, Or.inr rfl, fun h ↦ Set.disjoint_left.mp hclDisj hx h⟩
        · exact ⟨(closure HC)ᶜ, Or.inl rfl, hx⟩⟩
  have hKsubH : ulim ℱ S ⊆ HC ∪ HD := by
    intro x hxK
    rcases hKsub hxK with hxC | hxD
    · exact Or.inl (hC'HC ⟨hxK, hxC⟩)
    · exact Or.inr (hD'HD ⟨hxK, hxD⟩)
  obtain ⟨c, hcK, hcC⟩ := hKCne
  obtain ⟨d, hdK, hdD⟩ := hKDne
  have hS1 : {ω | Refines ω ω₀} ∈ ℱ := hℱtail ω₀
  have hS2 : {ω | S ω ⊆ HC ∪ HD} ∈ ℱ :=
    eventually_subset_of_ulim_subset ℱ (hHCo.union hHDo) hKsubH
  have hS3 : {ω | (S ω ∩ HC).Nonempty} ∈ ℱ := hcK HC hHCo (hC'HC ⟨hcK, hcC⟩)
  have hS4 : {ω | (S ω ∩ HD).Nonempty} ∈ ℱ := hdK HD hHDo (hD'HD ⟨hdK, hdD⟩)
  obtain ⟨ω, ⟨hω1, hω2⟩, ⟨hω3, hω4⟩⟩ :=
    Ultrafilter.nonempty_of_mem (ℱ.inter_mem (ℱ.inter_mem hS1 hS2) (ℱ.inter_mem hS3 hS4))
  obtain ⟨xC, hxCS, hxCHC⟩ := hω3
  obtain ⟨xD, hxDS, hxDHD⟩ := hω4
  obtain ⟨W, hWω, hWC, hWD⟩ := hωconn ω (closure HC) (closure HD)
    isClosed_closure isClosed_closure hclDisj
    (hω2.trans (union_subset_union subset_closure subset_closure))
    ⟨xC, hxCS, subset_closure hxCHC⟩ ⟨xD, hxDS, subset_closure hxDHD⟩
  obtain ⟨W', hW'ω₀, hWW'⟩ := hω1 W hWω
  rcases hW'ω₀ with rfl | hW'
  · obtain ⟨z, hzW, hzC⟩ := hWC
    exact hWW' hzW hzC
  · rw [mem_singleton_iff.mp hW'] at hWW'
    obtain ⟨z, hzW, hzD⟩ := hWD
    exact hWW' hzW hzD

/-- **TBE-OP-3655** is true: every indecomposable compact Hausdorff continuum is an Alexandroff
manifold with respect to the class of connected compact Hausdorff spaces. -/
theorem proved :
    QagtPartQ1.TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold := by
  intro X _ hIndec
  have hCont : IsContinuum X := hIndec.1
  have hNotDec : ¬ IsDecomposableContinuum X := hIndec.2
  have _ : Nontrivial X := hCont.1
  have _ : CompactSpace X := hCont.2.1
  have _ : ConnectedSpace X := hCont.2.2.1
  have _ : T2Space X := hCont.2.2.2
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro A B hAc hBc hABdisj hAint hBint
  by_contra hno
  push Not at hno
  have hbad : ∀ ω : FinOpenCover X, ∃ (P U V : Set X),
      IsClosed P ∧ Disjoint P (A ∪ B) ∧ IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      A ⊆ U ∧ B ⊆ V ∧ U ∪ V = Pᶜ ∧
      ∃ (Y : Type) (tY : TopologicalSpace Y) (g : ↥P → Y),
        @CompactSpace Y tY ∧ @T2Space Y tY ∧ @ConnectedSpace Y tY ∧
        @IsOmegaMap X Y _ tY ω.val P g := by
    intro ω
    obtain ⟨P, hPpart, Y, tY, g, hYc, hYt2, hYconn, hg⟩ := hno ω.val ω.property.2.1 ω.property.2.2
    obtain ⟨hPc, hPdisj, U, V, hUo, hVo, hUVdisj, hAU, hBV, hUVcov⟩ := hPpart
    exact ⟨P, U, V, hPc, hPdisj, hUo, hVo, hUVdisj, hAU, hBV, hUVcov,
      Y, tY, g, hYc, hYt2, hYconn, hg⟩
  choose P U V hPc _ hUo hVo hUVdisj hAU hBV hUVcov Y tY g hYc hYt2 hYconn hg using hbad
  have _ : (tailFilter X).NeBot := tailFilter_neBot X
  let ℱ : Ultrafilter (FinOpenCover X) := Ultrafilter.of (tailFilter X)
  have hℱtail : ∀ ω₀ : FinOpenCover X, {ω | Refines ω ω₀} ∈ ℱ := fun ω₀ ↦
    Ultrafilter.of_le (tailFilter X) (mem_tailFilter ω₀)
  let Kω : FinOpenCover X → Set X := fun ω ↦ U ω ∪ P ω
  let Lω : FinOpenCover X → Set X := fun ω ↦ V ω ∪ P ω
  let K : Set X := ulim ℱ Kω
  let L : Set X := ulim ℱ Lω
  obtain ⟨a, haInt⟩ := hAint
  obtain ⟨b, hbInt⟩ := hBint
  have haK : a ∈ K := fun O _ haO ↦ by
    have hall : {ω | (Kω ω ∩ O).Nonempty} = univ := by
      ext ω
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨a, Or.inl (hAU ω (interior_subset haInt)), haO⟩
    rw [hall]
    exact Filter.univ_mem
  have hbL : b ∈ L := fun O _ hbO ↦ by
    have hall : {ω | (Lω ω ∩ O).Nonempty} = univ := by
      ext ω
      simp only [mem_ofPred_eq, mem_univ, iff_true]
      exact ⟨b, Or.inl (hBV ω (interior_subset hbInt)), hbO⟩
    rw [hall]
    exact Filter.univ_mem
  have hbnotK : b ∉ K := by
    intro hbK
    have hmem := hbK (interior B) isOpen_interior hbInt
    obtain ⟨ω, x, hxK, hxB⟩ := Ultrafilter.nonempty_of_mem hmem
    have hxV : x ∈ V ω := hBV ω (interior_subset hxB)
    rcases hxK with hxU | hxP
    · exact Set.disjoint_left.mp (hUVdisj ω) hxU hxV
    · have hxUV : x ∈ U ω ∪ V ω := Or.inr hxV
      rw [hUVcov ω] at hxUV
      exact hxUV hxP
  have hanotL : a ∉ L := by
    intro haL
    have hmem := haL (interior A) isOpen_interior haInt
    obtain ⟨ω, x, hxL, hxA⟩ := Ultrafilter.nonempty_of_mem hmem
    have hxU : x ∈ U ω := hAU ω (interior_subset hxA)
    rcases hxL with hxV | hxP
    · exact Set.disjoint_left.mp (hUVdisj ω) hxU hxV
    · have hxUV : x ∈ U ω ∪ V ω := Or.inl hxU
      rw [hUVcov ω] at hxUV
      exact hxUV hxP
  have hKLcov : K ∪ L = univ := ulim_union_eq_univ ℱ fun ω ↦ by
    ext x
    simp only [Kω, Lω, mem_union, mem_univ, iff_true]
    by_cases hxP : x ∈ P ω
    · exact Or.inl (Or.inr hxP)
    · have hxUV : x ∈ U ω ∪ V ω := by rw [hUVcov ω]; exact hxP
      rcases hxUV with hxU | hxV
      · exact Or.inl (Or.inl hxU)
      · exact Or.inr (Or.inl hxV)
  have hKconn : IsConnected K :=
    isConnected_ulim ℱ hℱtail ⟨a, haK⟩ fun ω C D hCc hDc hCD hsub hC hD ↦
      @exists_mem_cover_meeting_both X _ _ _ ω.val (P ω) (U ω) (V ω)
        (hPc ω) (hUo ω) (hVo ω) (hUVdisj ω) (hUVcov ω) (Y ω) (tY ω) (hYt2 ω) (hYconn ω)
        (g ω) (hg ω) C D hCc hDc hCD hsub hC hD
  have hLconn : IsConnected L :=
    isConnected_ulim ℱ hℱtail ⟨b, hbL⟩ fun ω C D hCc hDc hCD hsub hC hD ↦
      @exists_mem_cover_meeting_both X _ _ _ ω.val (P ω) (V ω) (U ω)
        (hPc ω) (hVo ω) (hUo ω) (hUVdisj ω).symm (by rw [union_comm, hUVcov ω])
        (Y ω) (tY ω) (hYt2 ω) (hYconn ω) (g ω) (hg ω) C D hCc hDc hCD hsub hC hD
  exact hNotDec ⟨hCont, K, L, (isClosed_ulim ℱ Kω).isCompact, hKconn,
    fun h ↦ hbnotK (h ▸ mem_univ b), (isClosed_ulim ℱ Lω).isCompact, hLconn,
    fun h ↦ hanotL (h ▸ mem_univ a), hKLcov⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3655

end
end _Consolidated_007

-- Source: TbeOp3848.lean
section _Consolidated_008

/-!
# Monotonically dually countable GO-spaces have character at most `ℵ₁`

Problem TBE-OP-3848 (Porter, Question 7) asks whether a monotonically dually countable GO-space
can have character at least `ℵ₂`. The answer is no: `topCharacter_le_aleph_one_of_isGOSpace_of_mdc`
shows that every monotonically dually countable GO-space has character at most `ℵ₁`.

Fix a point `p`. If the set `L` of points below `p` had no cofinal subset of size at most `ℵ₁`,
then every subset of `L` of size at most `ℵ₁` would have a strict upper bound in `L`. Choose
`b x ∈ L` above each `x ∈ L`, and for `a ∈ L` consider the neighbourhood assignment `U a` sending
`x < p` to `(-∞, b x)`, `x > p` to `(p, ∞)` and `p` to `(a, ∞)`. These assignments shrink as `a`
grows, so the sets `s (U a)` grow; their union `D` is countable, since otherwise `ℵ₁` of its
points would already lie in a single `s (U a)`. The countable set of values `b x` for `x ∈ D`
below `p` has a strict upper bound `a ∈ L`, and `a` is then covered by no `U a x` with
`x ∈ s (U a)`, a contradiction. Hence `L` has a cofinal subset of size at most `ℵ₁`, and dually the
points above `p` have a coinitial subset of size at most `ℵ₁`. The open rays determined by these
two subsets, together with `[p, ∞)` and `(-∞, p]`, give by intersection a neighbourhood base at
`p` of size at most `ℵ₁`, using a convex basic neighbourhood inside any given neighbourhood.

## Main results

* `topCharacter_le_aleph_one_of_isGOSpace_of_mdc`: the character of a monotonically dually
  countable GO-space is at most `ℵ₁`.
* `disproved`: there is no monotonically dually countable GO-space of character at least `ℵ₂`.

## References and sources

* J. E. Porter, "Monotone properties defined by open neighborhood assignments", *Questions and
  Answers in General Topology* 28 (2010), 161–166, Definition 2, Theorem 6 and Question 7 (read).
  Porter shows that `ω₂ + 1` is not monotonically dually countable and leaves the general
  question open; no published source recording its answer was found.

The argument here, which extends the idea of Porter's Theorem 6 to the two sides of an arbitrary
point of a GO-space, was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3848

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

section Order

variable {X : Type} [TopologicalSpace X] [LinearOrder X]

/-- In a monotonically dually countable linearly ordered space with open rays, the points below
`p` have a cofinal subset of cardinality at most `ℵ₁`. -/
theorem exists_cofinal_Iio_mk_le_aleph_one (hlt : ∀ c : X, IsOpen (Iio c))
    (hgt : ∀ c : X, IsOpen (Ioi c)) (hM : IsMonotonicallyDuallyCountable X) (p : X) :
    ∃ C ⊆ Iio p, #C ≤ ℵ₁ ∧ ∀ x < p, ∃ c ∈ C, x ≤ c := by
  obtain ⟨s, hsc, hsm⟩ := hM
  by_contra hne
  -- every subset of `Iio p` of size at most `ℵ₁` has a strict upper bound below `p`
  have hub : ∀ S ⊆ Iio p, #S ≤ ℵ₁ → ∃ a < p, ∀ y ∈ S, y < a := by
    intro S hS hSc
    by_contra h
    push Not at h
    exact hne ⟨S, hS, hSc, h⟩
  have hb : ∀ x, ∃ y, x < p → x < y ∧ y < p := by
    intro x
    by_cases hx : x < p
    · obtain ⟨a, ha, hxa⟩ := hub {x} (by simpa only [singleton_subset_iff, mem_Iio] using hx)
        (by simpa using (aleph0_lt_aleph_one.trans' one_lt_aleph0).le)
      exact ⟨a, fun _ => ⟨hxa x rfl, ha⟩⟩
    · exact ⟨x, fun h => (hx h).elim⟩
  choose b hb using hb
  let U : X → X → Set X := fun a x =>
    if x < p then Iio (b x) else if p < x then Ioi p else Ioi a
  have hU : ∀ a < p, ∀ x, IsOpen (U a x) ∧ x ∈ U a x := by
    intro a ha x
    simp only [U]
    split_ifs with h1 h2
    · exact ⟨hlt _, (hb x h1).1⟩
    · exact ⟨hgt _, h2⟩
    · have : x = p := le_antisymm (not_lt.mp h2) (not_lt.mp h1)
      exact ⟨hgt _, this ▸ ha⟩
  have hmono : ∀ a a', a < p → a' < p → a ≤ a' → s (U a) ⊆ s (U a') := by
    intro a a' ha ha' haa'
    refine hsm _ _ (hU a ha) (hU a' ha') fun x => ?_
    simp only [U]
    split_ifs
    · exact le_rfl
    · exact le_rfl
    · exact Ioi_subset_Ioi haa'
  let D : Set X := ⋃ a ∈ Iio p, s (U a)
  have hD : D.Countable := by
    by_contra hDc
    have h1 : ℵ₁ ≤ #D := by
      rw [← le_aleph0_iff_set_countable] at hDc
      exact not_lt.mp fun h => hDc (lt_aleph_one_iff.mp h)
    obtain ⟨E, hED, hE⟩ := le_mk_iff_exists_subset.mp h1
    have hex : ∀ e : E, ∃ a, a < p ∧ (e : X) ∈ s (U a) := by
      intro e
      have := hED e.property
      simp only [D, mem_iUnion] at this
      obtain ⟨a, ha, he⟩ := this
      exact ⟨a, ha, he⟩
    choose f hf using hex
    obtain ⟨a, ha, hfa⟩ := hub (range f) (by rintro _ ⟨e, rfl⟩; exact (hf e).1)
      (mk_range_le.trans hE.le)
    have hEs : E ⊆ s (U a) := fun e he =>
      hmono _ _ (hf ⟨e, he⟩).1 ha (hfa _ ⟨⟨e, he⟩, rfl⟩).le (hf ⟨e, he⟩).2
    have := (mk_le_mk_of_subset hEs).trans
      (le_aleph0_iff_set_countable.mpr (hsc _ (hU a ha)).1)
    rw [hE] at this
    exact absurd this (not_le.mpr aleph0_lt_aleph_one)
  obtain ⟨a, ha, hSa⟩ := hub (b '' (D ∩ Iio p)) (by rintro _ ⟨x, hx, rfl⟩; exact (hb x hx.2).2)
    ((le_aleph0_iff_set_countable.mpr ((hD.mono inter_subset_left).image b)).trans
      aleph0_lt_aleph_one.le)
  have hcov := (hsc _ (hU a ha)).2
  have : a ∈ ⋃ x ∈ s (U a), U a x := hcov ▸ mem_univ a
  simp only [mem_iUnion] at this
  obtain ⟨x, hxs, hax⟩ := this
  have hxD : x ∈ D := mem_biUnion (show a ∈ Iio p from ha) hxs
  simp only [U] at hax
  split_ifs at hax with h1 h2
  · exact lt_asymm hax (hSa _ ⟨x, ⟨hxD, h1⟩, rfl⟩)
  · exact lt_asymm ha hax
  · exact lt_irrefl a hax

/-- In a monotonically dually countable linearly ordered space with open rays, for each point `p`
there are at most `ℵ₁` open sets containing `p` such that every open convex set `V` containing `p`
contains the part below `p` of one of them. -/
theorem exists_left_family (hlt : ∀ c : X, IsOpen (Iio c)) (hgt : ∀ c : X, IsOpen (Ioi c))
    (hM : IsMonotonicallyDuallyCountable X) (p : X) :
    ∃ 𝓛 : Set (Set X), #𝓛 ≤ ℵ₁ ∧ ∀ V : Set X, IsOpen V → V.OrdConnected → p ∈ V →
      ∃ Λ ∈ 𝓛, IsOpen Λ ∧ p ∈ Λ ∧ ∀ w ∈ Λ, w ≤ p → w ∈ V := by
  obtain ⟨C, hCp, hCc, hC⟩ := exists_cofinal_Iio_mk_le_aleph_one hlt hgt hM p
  refine ⟨Ioi '' C ∪ {Ici p}, ?_, ?_⟩
  · refine (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le
      (mk_image_le.trans hCc) ?_)
    rw [mk_singleton]
    exact (aleph0_lt_aleph_one.trans' one_lt_aleph0).le
  · intro V hV hVc hpV
    by_cases h : ∃ z ∈ V, z < p
    · obtain ⟨z, hzV, hzp⟩ := h
      obtain ⟨c, hcC, hzc⟩ := hC z hzp
      refine ⟨Ioi c, Or.inl ⟨c, hcC, rfl⟩, hgt c, hCp hcC, fun w hw hwp => ?_⟩
      exact hVc.out hzV hpV ⟨hzc.trans (le_of_lt hw), hwp⟩
    · push Not at h
      refine ⟨Ici p, Or.inr rfl, ?_, mem_Ici.mpr le_rfl, fun w hw hwp => ?_⟩
      · have : Ici p = V ∪ Ioi p := by
          ext w
          simp only [mem_Ici, mem_union, mem_Ioi]
          constructor
          · intro hw
            rcases hw.lt_or_eq with hw | rfl
            · exact Or.inr hw
            · exact Or.inl hpV
          · rintro (hw | hw)
            · exact h w hw
            · exact hw.le
        rw [this]
        exact hV.union (hgt p)
      · rwa [le_antisymm hwp hw]

/-- A monotonically dually countable linearly ordered space with open rays and a basis of convex
sets has character at most `ℵ₁` at every point. -/
theorem topCharacterAt_le_aleph_one (hlt : ∀ c : X, IsOpen (Iio c))
    (hgt : ∀ c : X, IsOpen (Ioi c)) (hM : IsMonotonicallyDuallyCountable X)
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (p : X) : topCharacterAt X p ≤ ℵ₁ := by
  obtain ⟨𝓛, h𝓛c, h𝓛⟩ := exists_left_family hlt hgt hM p
  obtain ⟨𝓡, h𝓡c, h𝓡⟩ := exists_left_family (X := Xᵒᵈ) (fun c => hgt (OrderDual.ofDual c))
    (fun c => hlt (OrderDual.ofDual c)) hM (OrderDual.toDual p)
  let 𝓡' : Set (Set X) := 𝓡
  let ℬ : Set (Set X) := {W ∈ image2 (· ∩ ·) 𝓛 𝓡' | IsOpen W ∧ p ∈ W}
  have hℬc : #ℬ ≤ ℵ₁ := by
    calc #ℬ ≤ #(image2 (· ∩ ·) 𝓛 𝓡') := mk_le_mk_of_subset fun W hW => hW.1
      _ ≤ #𝓛 * #𝓡' := mk_image2_le
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' h𝓛c h𝓡c
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  unfold topCharacterAt
  refine (csInf_le' ?_).trans hℬc
  refine ⟨ℬ, fun W hW => hW.2, fun U hU hpU => ?_, rfl⟩
  obtain ⟨V, hVB, hpV, hVU⟩ := hB.exists_subset_of_mem_open hpU hU
  have hVo := hB.isOpen hVB
  have hVc := hconv V hVB
  obtain ⟨Λ, hΛ, hΛo, hpΛ, hΛV⟩ := h𝓛 V hVo hVc hpV
  have hVc' : @OrdConnected Xᵒᵈ _ V :=
    ⟨fun x hx y hy _ hz => hVc.out hy hx ⟨hz.2, hz.1⟩⟩
  obtain ⟨Ρ, hΡ, hΡo, hpΡ, hΡV⟩ := h𝓡 V hVo hVc' hpV
  refine ⟨Λ ∩ Ρ, ⟨⟨Λ, hΛ, Ρ, hΡ, rfl⟩, hΛo.inter hΡo, hpΛ, hpΡ⟩, fun w hw => hVU ?_⟩
  rcases le_total w p with hwp | hpw
  · exact hΛV w hw.1 hwp
  · exact hΡV (OrderDual.toDual w) hw.2 hpw

end Order

/-- In a GO-space the open rays `{z | z < c}` are open. -/
theorem isOpen_Iio_of_basis {X : Type} [TopologicalSpace X] [LinearOrder X] [T1Space X]
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (c : X) : IsOpen (Iio c) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  obtain ⟨V, hVB, hxV, hVc⟩ :=
    hB.exists_subset_of_mem_open (show x ∈ ({c}ᶜ : Set X) from (ne_of_lt hx))
      isClosed_singleton.isOpen_compl
  refine ⟨V, fun v hv => ?_, hB.isOpen hVB, hxV⟩
  by_contra hcv
  exact hVc ((hconv V hVB).out hxV hv ⟨le_of_lt hx, not_lt.mp hcv⟩) rfl

/-- In a GO-space the open rays `{z | c < z}` are open. -/
theorem isOpen_Ioi_of_basis {X : Type} [TopologicalSpace X] [LinearOrder X] [T1Space X]
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (c : X) : IsOpen (Ioi c) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  obtain ⟨V, hVB, hxV, hVc⟩ :=
    hB.exists_subset_of_mem_open (show x ∈ ({c}ᶜ : Set X) from (ne_of_gt hx))
      isClosed_singleton.isOpen_compl
  refine ⟨V, fun v hv => ?_, hB.isOpen hVB, hxV⟩
  by_contra hcv
  exact hVc ((hconv V hVB).out hv hxV ⟨not_lt.mp hcv, le_of_lt hx⟩) rfl

/-- Every monotonically dually countable GO-space has character at most `ℵ₁`. -/
theorem topCharacter_le_aleph_one_of_isGOSpace_of_mdc {X : Type} [TopologicalSpace X]
    (hGO : IsGOSpace X) (hM : IsMonotonicallyDuallyCountable X) : topCharacter X ≤ ℵ₁ := by
  obtain ⟨_, _, B, hB, hconv⟩ := hGO
  exact ciSup_le' fun p => topCharacterAt_le_aleph_one (isOpen_Iio_of_basis hB hconv)
    (isOpen_Ioi_of_basis hB hconv) hM hB hconv p

/-- Porter's Question 7 has a negative answer: no monotonically dually countable GO-space has
character at least `ℵ₂`. -/
theorem disproved : ¬ PorterMonotonicallyDuallyCountableGOCharGeAlephTwo := by
  rintro ⟨X, _, hGO, hM, hle⟩
  have h := hle.trans (topCharacter_le_aleph_one_of_isGOSpace_of_mdc hGO hM)
  rw [aleph_le_aleph] at h
  exact absurd h (by norm_num)

end TopologyByExample.OpenProblems.Solutions.TbeOp3848

end
end _Consolidated_008

-- Source: TbeOp4487.lean
section _Consolidated_009

/-!
# TBE-OP-4487: Compact connected metrizable spaces 4-point cleavable over the simple triod embed

We prove `QagtPartQ1.ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds`
(A. V. Arhangel'skii & S. L. Thompson, QAGT 28(2), Question 4, p. 10): every compact, connected,
metrizable space `X` that is 4-point cleavable over `SimpleTriod` embeds into `SimpleTriod`.

## Proof overview

1. **At most 3 non-cut points:** Any 4 distinct points in `SimpleTriod` contain one point `y_k`
   separating two others `y_a, y_b` in `SimpleTriod`. Pulling back this separation along a
   continuous map cleaving 4 distinct non-cut points gives a contradiction.
2. **Moore's theorem:** Every nondegenerate compact connected Hausdorff space has at least 2
   non-cut points (via Zorn's lemma on nested cut-point separations).
3. **Arc characterization:** Any compact, connected, metrizable space `K` with two distinct points
   `a, b` such that every `x ∈ K \ {a, b}` separates `a` from `b` is homeomorphic to `[0, 1]` via
   a homeomorphism sending `a ↦ 0` and `b ↦ 1` (using the separation linear order, which matches
   the topology of `K`, followed by a countable sum of monotone Urysohn functions).
4. **3-non-cut-point decomposition:** If `X` has exactly 3 non-cut points `e 0, e 1, e 2`, the
   three tip-separation branches `B i = {x | x = e i ∨ x separates e i from {e j | j ≠ i}}` cover
   `X` and share a unique central cut point `v`, with `X = K 0 ∪ K 1 ∪ K 2` where each
   `K i = B i` is a compact connected metrizable space in which every `x ∈ K i \ {v, e i}`
   separates `v` from `e i`.
5. **Embedding into `SimpleTriod`:** If `|X| ≤ 1`, `X` embeds trivially. If `X` has 2 non-cut
   points, `X ≃ₜ [0, 1]` embeds into the first branch of `SimpleTriod`. If `X` has 3 non-cut
   points, gluing the three homeomorphisms `K i ≃ₜ [0, 1]` (sending `v ↦ 0`) onto the three
   branches of `SimpleTriod` yields a continuous bijection from compact `X` to Hausdorff
   `SimpleTriod`, hence a homeomorphism (and embedding).

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4487

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

/-! ### Step 1: 4-point cleavability over `SimpleTriod` implies at most 3 non-cut points -/

/-- Branch index of a point in `SimpleTriod \ {(0, 0)}`:
`0` for `(0, 1] × {0}`, `1` for `[-1, 0) × {0}`, `2` for `{0} × (0, 1]`. -/
noncomputable def triodBranch (p : ↥SimpleTriod) : Fin 3 :=
  if 0 < p.val.1 then 0 else if p.val.1 < 0 then 1 else 2

/-- Radial distance `|x| + |y|` from the center `(0, 0)` on `SimpleTriod`. -/
def triodRadius (p : ↥SimpleTriod) : ℝ :=
  |p.val.1| + |p.val.2|

/-- The center vertex `(0, 0)` of `SimpleTriod`. -/
def triodCenter : ↥SimpleTriod :=
  ⟨(0, 0), Or.inl ⟨le_rfl, zero_le_one, rfl⟩⟩

lemma triodRadius_eq_zero_iff (p : ↥SimpleTriod) : triodRadius p = 0 ↔ p = triodCenter := by
  constructor
  · intro h
    unfold triodRadius at h
    have h1 : |p.val.1| = 0 := by linarith [abs_nonneg p.val.1, abs_nonneg p.val.2]
    have h2 : |p.val.2| = 0 := by linarith [abs_nonneg p.val.1, abs_nonneg p.val.2]
    exact Subtype.ext (Prod.ext (abs_eq_zero.mp h1) (abs_eq_zero.mp h2))
  · rintro rfl
    simp only [triodRadius, mem_ofPred_eq, triodCenter, abs_zero, add_zero]

lemma triodRadius_pos_of_ne_center {p : ↥SimpleTriod} (hp : p ≠ triodCenter) :
    0 < triodRadius p :=
  lt_of_le_of_ne (add_nonneg (abs_nonneg _) (abs_nonneg _))
    (Ne.symm (mt (triodRadius_eq_zero_iff p).mp hp))

lemma triod_branch_eq_and_radius_eq {p q : ↥SimpleTriod} (hp : p ≠ triodCenter)
    (hq : q ≠ triodCenter) (hb : triodBranch p = triodBranch q)
    (hr : triodRadius p = triodRadius q) : p = q := by
  have hpProp := p.property
  have hqProp := q.property
  rcases hpProp with ⟨hp1, _, hp2⟩ | ⟨_, hp1, hp2⟩ | ⟨hp1, hp2, _⟩ <;>
  rcases hqProp with ⟨hq1, _, hq2⟩ | ⟨_, hq1, hq2⟩ | ⟨hq1, hq2, _⟩
  · have : p.val.1 = q.val.1 := by
      simp only [triodRadius, hp2, hq2, abs_zero, add_zero, abs_of_nonneg hp1,
        abs_of_nonneg hq1] at hr
      exact hr
    exact Subtype.ext (Prod.ext this (hp2.trans hq2.symm))
  · have hppos : 0 < p.val.1 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h.symm hp2))
    have hqneg : q.val.1 < 0 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h hq2))
    simp only [triodBranch, mem_ofPred_eq, hppos, ↓reduceIte, Fin.isValue,
        not_lt.mpr (le_of_lt hqneg), hqneg, zero_ne_one] at hb
  · have hppos : 0 < p.val.1 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h.symm hp2))
    simp only [triodBranch, mem_ofPred_eq, hppos, ↓reduceIte, Fin.isValue, hq1, lt_self_iff_false,
        Fin.reduceEq] at hb
  · have hpneg : p.val.1 < 0 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h hp2))
    have hqpos : 0 < q.val.1 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h.symm hq2))
    simp only [triodBranch, mem_ofPred_eq, not_lt.mpr (le_of_lt hpneg), ↓reduceIte, hpneg,
        Fin.isValue, hqpos, one_ne_zero] at hb
  · have : p.val.1 = q.val.1 := by
      simp only [triodRadius, hp2, hq2, abs_zero, add_zero, abs_of_nonpos hp1,
        abs_of_nonpos hq1] at hr
      linarith
    exact Subtype.ext (Prod.ext this (hp2.trans hq2.symm))
  · have hpneg : p.val.1 < 0 := lt_of_le_of_ne hp1 fun h ↦
      hp (Subtype.ext (Prod.ext h hp2))
    simp only [triodBranch, mem_ofPred_eq, not_lt.mpr (le_of_lt hpneg), ↓reduceIte, hpneg,
        Fin.isValue, hq1, lt_self_iff_false, Fin.reduceEq] at hb
  · have hqpos : 0 < q.val.1 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h.symm hq2))
    simp only [triodBranch, mem_ofPred_eq, hp1, lt_self_iff_false, ↓reduceIte, Fin.isValue, hqpos,
        Fin.reduceEq] at hb
  · have hqneg : q.val.1 < 0 := lt_of_le_of_ne hq1 fun h ↦
      hq (Subtype.ext (Prod.ext h hq2))
    simp only [triodBranch, mem_ofPred_eq, hp1, lt_self_iff_false, ↓reduceIte, Fin.isValue,
        not_lt.mpr (le_of_lt hqneg), hqneg, Fin.reduceEq] at hb
  · have : p.val.2 = q.val.2 := by
      simp only [triodRadius, hp1, hq1, abs_zero, zero_add, abs_of_nonneg hp2,
        abs_of_nonneg hq2] at hr
      exact hr
    exact Subtype.ext (Prod.ext (hp1.trans hq1.symm) this)

lemma isOpen_triod_outer (b : Fin 3) {r : ℝ} (hr : 0 < r) :
    IsOpen {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b ∧ r < triodRadius p} := by
  have heq : {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b ∧ r < triodRadius p} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | r < q.1}
        | 1 => {q : ℝ × ℝ | q.1 < -r}
        | 2 => {q : ℝ × ℝ | r < q.2}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h2, abs_zero, add_zero, abs_of_nonneg h1] at hrad
          exact hrad
        · intro hlt
          have hpos : 0 < p.val.1 := lt_trans hr hlt
          refine ⟨fun h ↦ by simp [h, triodCenter] at hpos, ?_, ?_⟩
          · simp only [hpos, ↓reduceIte, Fin.isValue, Fin.zero_eta]
          · simp only [abs_of_nonneg h1, mem_ofPred_eq, h2, abs_zero, add_zero, hlt]
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h h2))
          simp only [not_lt.mpr h1, ↓reduceIte, hneg, Fin.isValue, Fin.zero_eta, one_ne_zero] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, hb, _⟩
          simp only [h1, lt_self_iff_false, ↓reduceIte, Fin.isValue, Fin.zero_eta,
              Fin.reduceEq] at hb
        · intro hlt
          linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp only [hpos, ↓reduceIte, Fin.isValue, Fin.mk_one, zero_ne_one] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h2, abs_zero, add_zero, abs_of_nonpos h1] at hrad
          linarith
        · intro hlt
          have hneg : p.val.1 < 0 := by linarith
          refine ⟨fun h ↦ by simp [h, triodCenter] at hneg, ?_, ?_⟩
          · simp only [not_lt.mpr (le_of_lt hneg), ↓reduceIte, hneg, Fin.isValue, Fin.mk_one]
          · simp only [abs_of_nonpos h1, mem_ofPred_eq, h2, abs_zero, add_zero]; linarith
      · constructor
        · rintro ⟨_, hb, _⟩
          simp only [h1, lt_self_iff_false, ↓reduceIte, Fin.isValue, Fin.mk_one, Fin.reduceEq] at hb
        · intro hlt
          linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp only [hpos, ↓reduceIte, Fin.isValue, Fin.reduceFinMk, Fin.reduceEq] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨hne, hb, _⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h h2))
          simp only [not_lt.mpr h1, ↓reduceIte, hneg, Fin.isValue, Fin.reduceFinMk,
              Fin.reduceEq] at hb
        · intro hlt
          linarith
      · constructor
        · rintro ⟨_, _, hrad⟩
          simp only [h1, abs_zero, zero_add, abs_of_nonneg h2] at hrad
          exact hrad
        · intro hlt
          have hpos : 0 < p.val.2 := lt_trans hr hlt
          refine ⟨fun h ↦ by simp [h, triodCenter] at hpos, ?_, ?_⟩
          · simp only [h1, lt_self_iff_false, ↓reduceIte, Fin.isValue, Fin.reduceFinMk]
          · simp only [h1, abs_zero, abs_of_nonneg h2, mem_ofPred_eq, zero_add, hlt]
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_snd).preimage continuous_subtypeVal

lemma isOpen_triod_inner (b : Fin 3) {r : ℝ} (hr : 0 < r) :
    IsOpen {p : ↥SimpleTriod | p = triodCenter ∨ triodBranch p ≠ b ∨ triodRadius p < r} := by
  have heq : {p : ↥SimpleTriod | p = triodCenter ∨ triodBranch p ≠ b ∨ triodRadius p < r} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | q.1 < r}
        | 1 => {q : ℝ × ℝ | -r < q.1}
        | 2 => {q : ℝ × ℝ | q.2 < r}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · rintro (rfl | hb | hrad)
          · exact hr
          · by_contra hge
            push Not at hge
            have hpos : 0 < p.val.1 := lt_of_lt_of_le hr hge
            exact hb (by simp only [hpos, ↓reduceIte, Fin.isValue, Fin.zero_eta])
          · simp only [h2, abs_zero, add_zero, abs_of_nonneg h1] at hrad
            exact hrad
        · intro hlt
          exact Or.inr (Or.inr (by simp [h2, abs_of_nonneg h1, hlt]))
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 h0
            exact Or.inr (Or.inl (by simp [not_lt.mpr h1, hneg]))
      · constructor
        · intro _; linarith
        · intro _
          exact Or.inr (Or.inl (by simp [h1]))
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 (Ne.symm h0)
            exact Or.inr (Or.inl (by simp [hpos]))
      · constructor
        · rintro (rfl | hb | hrad)
          · simp only [triodCenter, mem_ofPred_eq, Left.neg_neg_iff]; linarith
          · by_contra hle
            push Not at hle
            have hneg : p.val.1 < 0 := by linarith
            exact hb (by simp only [not_lt.mpr h1, ↓reduceIte, hneg, Fin.isValue, Fin.mk_one])
          · simp only [h2, abs_zero, add_zero, abs_of_nonpos h1] at hrad
            linarith
        · intro hlt
          exact Or.inr (Or.inr (by simp [h2, abs_of_nonpos h1]; linarith))
      · constructor
        · intro _; linarith
        · intro _
          exact Or.inr (Or.inl (by simp [h1]))
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch, triodRadius]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 (Ne.symm h0)
            exact Or.inr (Or.inl (by simp [hpos]))
      · constructor
        · intro _; linarith
        · intro _
          by_cases h0 : p.val.1 = 0
          · exact Or.inl (Subtype.ext (Prod.ext h0 h2))
          · have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 h0
            exact Or.inr (Or.inl (by simp [not_lt.mpr h1, hneg]))
      · constructor
        · rintro (rfl | hb | hrad)
          · exact hr
          · exact absurd (by simp [h1]) hb
          · simp only [h1, abs_zero, zero_add, abs_of_nonneg h2] at hrad
            exact hrad
        · intro hlt
          exact Or.inr (Or.inr (by simp [h1, abs_of_nonneg h2, hlt]))
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_snd continuous_const).preimage continuous_subtypeVal

lemma isOpen_triod_branch (b : Fin 3) :
    IsOpen {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b} := by
  have heq : {p : ↥SimpleTriod | p ≠ triodCenter ∧ triodBranch p = b} =
      Subtype.val ⁻¹' (match b with
        | 0 => {q : ℝ × ℝ | 0 < q.1}
        | 1 => {q : ℝ × ℝ | q.1 < 0}
        | 2 => {q : ℝ × ℝ | 0 < q.2}) := by
    ext p
    fin_cases b
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h.symm h2))
        · intro hlt
          exact ⟨fun h ↦ by simp [h, triodCenter] at hlt, by simp [hlt]⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
          simp only [not_lt.mpr h1, ↓reduceIte, hneg, Fin.isValue, Fin.zero_eta, one_ne_zero] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨_, hb⟩; simp only [h1, lt_self_iff_false, ↓reduceIte, Fin.isValue, Fin.zero_eta,
            Fin.reduceEq] at hb
        · intro hlt; linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp only [hpos, ↓reduceIte, Fin.isValue, Fin.mk_one, zero_ne_one] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
        · intro hlt
          exact ⟨fun h ↦ by simp only [h, triodCenter, mem_ofPred_eq, lt_self_iff_false] at hlt,
            by simp only [not_lt.mpr (le_of_lt hlt), ↓reduceIte, hlt, Fin.isValue, Fin.mk_one]⟩
      · constructor
        · intro ⟨_, hb⟩; simp only [h1, lt_self_iff_false, ↓reduceIte, Fin.isValue, Fin.mk_one,
            Fin.reduceEq] at hb
        · intro hlt; linarith
    · simp only [mem_ofPred_eq, mem_preimage, triodBranch]
      rcases p.property with ⟨h1, _, h2⟩ | ⟨_, h1, h2⟩ | ⟨h1, h2, _⟩
      · constructor
        · intro ⟨hne, hb⟩
          have hpos : 0 < p.val.1 := lt_of_le_of_ne h1 fun h ↦
            hne (Subtype.ext (Prod.ext h.symm h2))
          simp only [hpos, ↓reduceIte, Fin.isValue, Fin.reduceFinMk, Fin.reduceEq] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, hb⟩
          have hneg : p.val.1 < 0 := lt_of_le_of_ne h1 fun h ↦ hne (Subtype.ext (Prod.ext h h2))
          simp only [not_lt.mpr h1, ↓reduceIte, hneg, Fin.isValue, Fin.reduceFinMk,
              Fin.reduceEq] at hb
        · intro hlt; linarith
      · constructor
        · intro ⟨hne, _⟩
          exact lt_of_le_of_ne h2 fun h ↦ hne (Subtype.ext (Prod.ext h1 h.symm))
        · intro hlt
          exact ⟨fun h ↦ by simp [h, triodCenter] at hlt, by simp [h1]⟩
  rw [heq]
  fin_cases b
  · exact (isOpen_lt continuous_const continuous_fst).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_fst continuous_const).preimage continuous_subtypeVal
  · exact (isOpen_lt continuous_const continuous_snd).preimage continuous_subtypeVal

/-- Among any 4 distinct points in `SimpleTriod`, one separates two others. -/
lemma triod_four_points_separation (y : Fin 4 → ↥SimpleTriod) (hy : Injective y) :
    ∃ (k a b : Fin 4) (U V : Set ↥SimpleTriod),
      IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = ({y k}ᶜ : Set ↥SimpleTriod) ∧
      y a ∈ U ∧ y b ∈ V := by
  classical
  by_cases hbranch : ∃ (s : Fin 3) (i j : Fin 4),
      i ≠ j ∧ y i ≠ triodCenter ∧ y j ≠ triodCenter ∧
      triodBranch (y i) = s ∧ triodBranch (y j) = s
  · obtain ⟨s, i₀, j₀, hij₀, hi₀c, hj₀c, hi₀s, hj₀s⟩ := hbranch
    let S : Finset (Fin 4) := Finset.univ.filter fun i ↦ y i ≠ triodCenter ∧ triodBranch (y i) = s
    have hSge : 2 ≤ S.card := by
      have hsub : ({i₀, j₀} : Finset (Fin 4)) ⊆ S := by
        intro t ht
        rcases Finset.mem_insert.mp ht with rfl | ht'
        · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi₀c, hi₀s⟩
        · rw [Finset.mem_singleton.mp ht']
          exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hj₀c, hj₀s⟩
      calc 2 = ({i₀, j₀} : Finset (Fin 4)).card := (Finset.card_pair hij₀).symm
        _ ≤ S.card := Finset.card_le_card hsub
    have hSne : S.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨a, haS, haMax⟩ := S.exists_max_image (fun i ↦ triodRadius (y i)) hSne
    have hS'ne : (S.erase a).Nonempty := by
      rw [← Finset.card_pos, Finset.card_erase_of_mem haS]
      omega
    obtain ⟨k, hkS', hkMax⟩ := (S.erase a).exists_max_image (fun i ↦ triodRadius (y i)) hS'ne
    have hka : k ≠ a := (Finset.mem_erase.mp hkS').1
    have hkS : k ∈ S := (Finset.mem_erase.mp hkS').2
    have hac : y a ≠ triodCenter := (Finset.mem_filter.mp haS).2.1
    have has : triodBranch (y a) = s := (Finset.mem_filter.mp haS).2.2
    have hkc : y k ≠ triodCenter := (Finset.mem_filter.mp hkS).2.1
    have hks : triodBranch (y k) = s := (Finset.mem_filter.mp hkS).2.2
    have hrlt : triodRadius (y k) < triodRadius (y a) := by
      refine lt_of_le_of_ne (haMax k hkS) fun heq ↦ hka (hy ?_)
      exact triod_branch_eq_and_radius_eq hkc hac (hks.trans has.symm) heq
    have hexB : ∃ b : Fin 4, b ≠ a ∧ b ≠ k := by
      have hcard : ({a, k} : Finset (Fin 4)).card < (Finset.univ : Finset (Fin 4)).card := by
        rw [Finset.card_pair hka.symm, Finset.card_fin]; omega
      obtain ⟨b, _, hbnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      exact ⟨b, fun h ↦ hbnot (by rw [h]; simp), fun h ↦ hbnot (by rw [h]; simp)⟩
    obtain ⟨b, hba, hbk⟩ := hexB
    let r : ℝ := triodRadius (y k)
    have hrpos : 0 < r := triodRadius_pos_of_ne_center hkc
    let U : Set ↥SimpleTriod :=
      {p | p ≠ triodCenter ∧ triodBranch p = s ∧ r < triodRadius p}
    let V : Set ↥SimpleTriod :=
      {p | p = triodCenter ∨ triodBranch p ≠ s ∨ triodRadius p < r}
    refine ⟨k, a, b, U, V, isOpen_triod_outer s hrpos, isOpen_triod_inner s hrpos, ?_, ?_,
      ⟨hac, has, hrlt⟩, ?_⟩
    · rw [Set.disjoint_left]
      rintro p ⟨hpne, hpb, hpr⟩ (rfl | hpb' | hpr')
      · exact hpne rfl
      · exact hpb' hpb
      · linarith
    · ext p
      simp only [U, V, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro (⟨_, _, hpr⟩ | (hpc | hpb | hpr)) rfl
        · linarith
        · exact hkc hpc
        · exact hpb hks
        · linarith
      · intro hpne
        by_cases hpc : p = triodCenter
        · exact Or.inr (Or.inl hpc)
        · by_cases hpb : triodBranch p = s
          · rcases lt_trichotomy (triodRadius p) r with hlt | heq | hgt
            · exact Or.inr (Or.inr (Or.inr hlt))
            · exact absurd (triod_branch_eq_and_radius_eq hpc hkc (hpb.trans hks.symm) heq) hpne
            · exact Or.inl ⟨hpc, hpb, hgt⟩
          · exact Or.inr (Or.inr (Or.inl hpb))
    · by_cases hbc : y b = triodCenter
      · exact Or.inl hbc
      · by_cases hbs : triodBranch (y b) = s
        · have hbS' : b ∈ S.erase a :=
            Finset.mem_erase.mpr ⟨hba, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hbc, hbs⟩⟩
          have hble : triodRadius (y b) ≤ r := hkMax b hbS'
          have hblt : triodRadius (y b) < r := lt_of_le_of_ne hble fun heq ↦
            hbk (hy (triod_branch_eq_and_radius_eq hbc hkc (hbs.trans hks.symm) heq))
          exact Or.inr (Or.inr hblt)
        · exact Or.inr (Or.inl hbs)
  · push Not at hbranch
    have hexC : ∃ k : Fin 4, y k = triodCenter := by
      by_contra hnoC
      push Not at hnoC
      have hnotInj : ¬ Injective (fun i : Fin 4 ↦ triodBranch (y i)) := by
        intro hinj
        have := Fintype.card_le_of_injective _ hinj
        simp only [Fintype.card_fin, Nat.reduceLeDiff] at this
      rw [Injective] at hnotInj
      push Not at hnotInj
      obtain ⟨i, j, heq, hne⟩ := hnotInj
      exact hbranch (triodBranch (y i)) i j hne (hnoC i) (hnoC j) rfl heq.symm
    obtain ⟨k, hkc⟩ := hexC
    have hexA : ∃ a : Fin 4, a ≠ k :=
      if h : (0 : Fin 4) = k then ⟨1, by omega⟩ else ⟨0, h⟩
    obtain ⟨a, hak⟩ := hexA
    have hexB : ∃ b : Fin 4, b ≠ k ∧ b ≠ a := by
      have hcard : ({k, a} : Finset (Fin 4)).card < (Finset.univ : Finset (Fin 4)).card := by
        rw [Finset.card_pair hak.symm, Finset.card_fin]; omega
      obtain ⟨b, _, hbnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
      exact ⟨b, fun h ↦ hbnot (by rw [h]; simp), fun h ↦ hbnot (by rw [h]; simp)⟩
    obtain ⟨b, hbk, hba⟩ := hexB
    have hac : y a ≠ triodCenter := fun h ↦ hak (hy (h.trans hkc.symm))
    have hbc : y b ≠ triodCenter := fun h ↦ hbk (hy (h.trans hkc.symm))
    have hbrNe : triodBranch (y a) ≠ triodBranch (y b) := fun h ↦
      hbranch (triodBranch (y a)) a b hba.symm hac hbc rfl h.symm
    let s := triodBranch (y a)
    let U : Set ↥SimpleTriod := {p | p ≠ triodCenter ∧ triodBranch p = s}
    let V : Set ↥SimpleTriod := {p | p ≠ triodCenter ∧ triodBranch p ≠ s}
    have hUo : IsOpen U := isOpen_triod_branch s
    have hVo : IsOpen V := by
      have hVeq : V = ⋃ (t : Fin 3) (_ : t ≠ s), {p | p ≠ triodCenter ∧ triodBranch p = t} := by
        ext p
        simp only [V, mem_ofPred_eq, mem_iUnion]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨triodBranch p, h2, h1, rfl⟩, fun ⟨_, ht, h1, h2⟩ ↦ ⟨h1, h2 ▸ ht⟩⟩
      rw [hVeq]
      exact isOpen_iUnion fun t ↦ isOpen_iUnion fun _ ↦ isOpen_triod_branch t
    refine ⟨k, a, b, U, V, hUo, hVo, Set.disjoint_left.mpr fun _ h₁ h₂ ↦ h₂.2 h₁.2, ?_,
      ⟨hac, rfl⟩, ⟨hbc, hbrNe.symm⟩⟩
    ext p
    simp only [U, V, hkc, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
    tauto

lemma isPreconnected_iff_subset_of_disjoint_open' {X : Type} [TopologicalSpace X] {s : Set X} :
    IsPreconnected s ↔ ∀ u v : Set X, IsOpen u → IsOpen v → s ⊆ u ∪ v → s ∩ (u ∩ v) = ∅ →
      s ⊆ u ∨ s ⊆ v := by
  constructor
  · intro hs u v hu hv hsub hdisj
    by_contra h
    push Not at h
    rcases h with ⟨hnu, hnv⟩
    obtain ⟨x, hxs, hxu⟩ := Set.not_subset.mp hnu
    obtain ⟨y, hys, hyv⟩ := Set.not_subset.mp hnv
    obtain ⟨z, hz⟩ := hs u v hu hv hsub
      ⟨y, hys, (hsub hys).resolve_right hyv⟩ ⟨x, hxs, (hsub hxs).resolve_left hxu⟩
    rw [hdisj] at hz
    exact hz
  · intro h u v hu hv hsub ⟨x, hxs, hxu⟩ ⟨y, hys, hyv⟩
    by_contra hempty
    have heq : s ∩ (u ∩ v) = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
    rcases h u v hu hv hsub heq with hsu | hsv
    · have : y ∈ s ∩ (u ∩ v) := ⟨hys, hsu hys, hyv⟩
      rw [heq] at this
      exact this
    · have : x ∈ s ∩ (u ∩ v) := ⟨hxs, hxu, hsv hxs⟩
      rw [heq] at this
      exact this

/-- A 4-point cleavable space over `SimpleTriod` cannot have 4 distinct non-cut points. -/
lemma not_four_nonCutPoints {X : Type} [TopologicalSpace X]
    (hcleave : IsNPointCleavableOver 4 X ↥SimpleTriod)
    (x : Fin 4 → X) (hx : Injective x)
    (hnc : ∀ i : Fin 4, IsConnected ({x i}ᶜ : Set X)) : False := by
  obtain ⟨f, hf, hfib⟩ := hcleave x
  have hfinj : Injective (fun i : Fin 4 ↦ f (x i)) := by
    intro i j hij
    have hmem : x i ∈ f ⁻¹' {f (x j)} := hij
    rw [hfib j] at hmem
    exact hx hmem
  obtain ⟨k, a, b, U, V, hUo, hVo, hUVdisj, hUVcov, haU, hbV⟩ :=
    triod_four_points_separation (fun i ↦ f (x i)) hfinj
  have hcov : ({x k}ᶜ : Set X) ⊆ f ⁻¹' U ∪ f ⁻¹' V := by
    intro z hz
    have hfz : f z ∈ ({f (x k)}ᶜ : Set ↥SimpleTriod) := by
      intro heq
      have : z ∈ f ⁻¹' {f (x k)} := heq
      rw [hfib k] at this
      exact hz this
    rw [← hUVcov] at hfz
    exact hfz
  have hdisj : ({x k}ᶜ : Set X) ∩ (f ⁻¹' U ∩ f ⁻¹' V) = ∅ := by
    ext z
    simp only [mem_inter_iff, mem_preimage, mem_empty_iff_false, iff_false, not_and]
    intro _ hzU hzV
    exact Set.disjoint_left.mp hUVdisj hzU hzV
  rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hnc k).2
      (f ⁻¹' U) (f ⁻¹' V) (hUo.preimage hf) (hVo.preimage hf) hcov hdisj with hsubU | hsubV
  · have hbk : x b ∈ ({x k}ᶜ : Set X) := fun h ↦ by
      have : f (x b) = f (x k) := congrArg f h
      have : f (x b) ∈ U ∪ V := Or.inr hbV
      rw [hUVcov] at this
      exact this ‹f (x b) = f (x k)›
    exact Set.disjoint_left.mp hUVdisj (hsubU hbk) hbV
  · have hak : x a ∈ ({x k}ᶜ : Set X) := fun h ↦ by
      have : f (x a) = f (x k) := congrArg f h
      have : f (x a) ∈ U ∪ V := Or.inl haU
      rw [hUVcov] at this
      exact this ‹f (x a) = f (x k)›
    exact Set.disjoint_left.mp hUVdisj haU (hsubV hak)

/-! ### Step 2: Cut-point connectedness lemmas and Moore's theorem (≥ 2 non-cut points) -/

/-- If `U` is a nonempty proper open set with `closure U ⊆ U ∪ {x}` in a connected space `X`,
then `U ∪ {x}` is closed and connected. -/
lemma isClosed_and_isConnected_union_singleton {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {x : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V) (hUVdisj : Disjoint U V)
    (hUVcov : U ∪ V = {x}ᶜ) : IsClosed (U ∪ {x}) ∧ IsConnected (U ∪ {x}) := by
  have hUeq : U ∪ {x} = Vᶜ := by
    ext z
    constructor
    · rintro (hzU | hzx) hzV
      · exact Set.disjoint_left.mp hUVdisj hzU hzV
      · have hzx' : z = x := hzx
        have : z ∈ U ∪ V := Or.inr hzV
        rw [hUVcov] at this
        exact this hzx'
    · intro hzV
      by_cases hzx : z = x
      · exact Or.inr hzx
      · have : z ∈ U ∪ V := by rw [hUVcov]; exact hzx
        exact Or.inl (this.resolve_right hzV)
  have hUc : IsClosed (U ∪ {x}) := by rw [hUeq]; exact hVo.isClosed_compl
  refine ⟨hUc, ⟨x, Or.inr rfl⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro A B hAc hBc hsub hdisj
  have hxAB : x ∈ A ∪ B := hsub (Or.inr rfl)
  rcases hxAB with hxA | hxB
  · left
    have hBM : IsClosed ((U ∪ {x}) ∩ B) := hUc.inter hBc
    have hBeq : (U ∪ {x}) ∩ B = U ∩ Aᶜ := by
      ext z
      constructor
      · rintro ⟨hzU | hzx, hzB⟩
        · refine ⟨hzU, fun hzA ↦ ?_⟩
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inl hzU, hzA, hzB⟩
          rw [hdisj] at this
          exact this
        · have hzx' : z = x := hzx
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr hzx', hzx' ▸ hxA, hzB⟩
          rw [hdisj] at this
          exact False.elim this
      · rintro ⟨hzU, hzA⟩
        exact ⟨Or.inl hzU, (hsub (Or.inl hzU)).resolve_left hzA⟩
    have hBo : IsOpen ((U ∪ {x}) ∩ B) := by rw [hBeq]; exact hUo.inter hAc.isOpen_compl
    rcases isClopen_iff.mp ⟨hBM, hBo⟩ with hempty | huniv
    · intro z hz
      rcases hsub hz with hzA | hzB
      · exact hzA
      · have : z ∈ (U ∪ {x}) ∩ B := ⟨hz, hzB⟩
        rw [hempty] at this
        exact False.elim this
    · have : x ∈ (U ∪ {x}) ∩ B := by rw [huniv]; trivial
      have : x ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr rfl, hxA, this.2⟩
      rw [hdisj] at this
      exact False.elim this
  · right
    have hAM : IsClosed ((U ∪ {x}) ∩ A) := hUc.inter hAc
    have hAeq : (U ∪ {x}) ∩ A = U ∩ Bᶜ := by
      ext z
      constructor
      · rintro ⟨hzU | hzx, hzA⟩
        · refine ⟨hzU, fun hzB ↦ ?_⟩
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inl hzU, hzA, hzB⟩
          rw [hdisj] at this
          exact this
        · have hzx' : z = x := hzx
          have : z ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr hzx', hzA, hzx' ▸ hxB⟩
          rw [hdisj] at this
          exact False.elim this
      · rintro ⟨hzU, hzB⟩
        exact ⟨Or.inl hzU, (hsub (Or.inl hzU)).resolve_right hzB⟩
    have hAo : IsOpen ((U ∪ {x}) ∩ A) := by rw [hAeq]; exact hUo.inter hBc.isOpen_compl
    rcases isClopen_iff.mp ⟨hAM, hAo⟩ with hempty | huniv
    · intro z hz
      rcases hsub hz with hzA | hzB
      · have : z ∈ (U ∪ {x}) ∩ A := ⟨hz, hzA⟩
        rw [hempty] at this
        exact False.elim this
      · exact hzB
    · have : x ∈ (U ∪ {x}) ∩ A := by rw [huniv]; trivial
      have : x ∈ (U ∪ {x}) ∩ (A ∩ B) := ⟨Or.inr rfl, this.2, hxB⟩
      rw [hdisj] at this
      exact False.elim this

/-- A point `x` is a cut point of `X` iff `{x}ᶜ` is disconnected (splits into two disjoint nonempty
open sets). -/
lemma not_isConnected_compl_singleton_iff {X : Type} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] (x : X) :
    ¬ IsConnected ({x}ᶜ : Set X) ↔
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧
        Disjoint U V ∧ U ∪ V = {x}ᶜ := by
  have hne : ({x}ᶜ : Set X).Nonempty := by
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, hy⟩
  constructor
  · intro hnc
    have hnp : ¬ IsPreconnected ({x}ᶜ : Set X) := fun hp ↦ hnc ⟨hne, hp⟩
    rw [isPreconnected_iff_subset_of_disjoint_open'] at hnp
    push Not at hnp
    obtain ⟨U', V', hU'o, hV'o, hsub, hdisj, hnotU', hnotV'⟩ := hnp
    let U : Set X := U' ∩ {x}ᶜ
    let V : Set X := V' ∩ {x}ᶜ
    have hUo : IsOpen U := hU'o.inter isClosed_singleton.isOpen_compl
    have hVo : IsOpen V := hV'o.inter isClosed_singleton.isOpen_compl
    have hUVcov : U ∪ V = {x}ᶜ := by
      ext z
      simp only [U, V, mem_union, mem_inter_iff, mem_compl_iff, mem_singleton_iff]
      refine ⟨fun h ↦ by rcases h with ⟨_, h⟩ | ⟨_, h⟩ <;> exact h, fun hz ↦ ?_⟩
      rcases hsub hz with hzU | hzV
      · exact Or.inl ⟨hzU, hz⟩
      · exact Or.inr ⟨hzV, hz⟩
    have hUVdisj : Disjoint U V := by
      rw [Set.disjoint_left]
      rintro z ⟨hzU', hzx⟩ ⟨hzV', _⟩
      have : z ∈ {x}ᶜ ∩ (U' ∩ V') := ⟨hzx, hzU', hzV'⟩
      rw [hdisj] at this
      exact this
    have hUne : U.Nonempty := by
      by_contra h
      have hUempty : U = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ h ⟨z, hz⟩
      apply hnotV'
      intro z hz
      have hzUV : z ∈ U ∪ V := by rw [hUVcov]; exact hz
      rw [hUempty, empty_union] at hzUV
      exact hzUV.1
    have hVne : V.Nonempty := by
      by_contra h
      have hVempty : V = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ h ⟨z, hz⟩
      apply hnotU'
      intro z hz
      have hzUV : z ∈ U ∪ V := by rw [hUVcov]; exact hz
      rw [hVempty, union_empty] at hzUV
      exact hzUV.1
    exact ⟨U, V, hUo, hVo, hUne, hVne, hUVdisj, hUVcov⟩
  · rintro ⟨U, V, hUo, hVo, ⟨u, hu⟩, ⟨v, hv⟩, hUVdisj, hUVcov⟩ hconn
    have hdisj : ({x}ᶜ : Set X) ∩ (U ∩ V) = ∅ := by
      ext z
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ hzU hzV
      exact Set.disjoint_left.mp hUVdisj hzU hzV
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp hconn.2 U V hUo hVo (by rw [hUVcov])
        hdisj with hsubU | hsubV
    · have hvx : v ∈ ({x}ᶜ : Set X) := by rw [← hUVcov]; exact Or.inr hv
      exact Set.disjoint_left.mp hUVdisj (hsubU hvx) hv
    · have hux : u ∈ ({x}ᶜ : Set X) := by rw [← hUVcov]; exact Or.inl hu
      exact Set.disjoint_left.mp hUVdisj hu (hsubV hux)

/-- If `U ∪ V = {x}ᶜ` is a separation by disjoint open sets in a connected space `X`, then `Uᶜ` is
connected. -/
lemma isConnected_compl_cutSide {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {x : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V) (hdisj : Disjoint U V)
    (hcov : U ∪ V = {x}ᶜ) : IsConnected Uᶜ := by
  have heq : Uᶜ = V ∪ {x} := by
    ext z
    constructor
    · intro hzU
      by_cases hzx : z = x
      · exact Or.inr hzx
      · have : z ∈ U ∪ V := by rw [hcov]; exact hzx
        exact Or.inl (this.resolve_left hzU)
    · rintro (hzV | hzx) hzU
      · exact Set.disjoint_left.mp hdisj hzU hzV
      · have hzx' : z = x := hzx
        have : z ∈ U ∪ V := Or.inl hzU
        rw [hcov] at this
        exact this hzx'
  rw [heq]
  exact (isClosed_and_isConnected_union_singleton hVo hUo hdisj.symm (by rw [union_comm, hcov])).2

/-- A cut-side `U` of a cut point `x` in a compact connected Hausdorff space `X` contains a
non-cut point of `X` (Moore's theorem, side-localized form via Zorn's lemma). -/
lemma exists_nonCutPoint_in_cutSide {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {x₀ : X} {U₀ V₀ : Set X}
    (hU₀o : IsOpen U₀) (hV₀o : IsOpen V₀) (hU₀ne : U₀.Nonempty) (hV₀ne : V₀.Nonempty)
    (hUV₀disj : Disjoint U₀ V₀) (hUV₀cov : U₀ ∪ V₀ = {x₀}ᶜ) :
    ∃ e ∈ U₀, IsConnected ({e}ᶜ : Set X) := by
  have _ : Nontrivial X := ⟨⟨x₀, hU₀ne.some, fun h ↦ by
    have : x₀ ∈ U₀ ∪ V₀ := Or.inl (h ▸ hU₀ne.some_mem)
    rw [hUV₀cov] at this
    exact this rfl⟩⟩
  let CutPair : Type := {p : X × Set X //
    ∃ V : Set X, IsOpen p.2 ∧ IsOpen V ∧ p.2.Nonempty ∧ V.Nonempty ∧
      Disjoint p.2 V ∧ p.2 ∪ V = {p.1}ᶜ}
  let r : CutPair → CutPair → Prop := fun p q ↦ p = q ∨ q.val.2 ∪ {q.val.1} ⊆ p.val.2
  have hr_refl : ∀ p : CutPair, r p p := fun _ ↦ Or.inl rfl
  have hr_trans : ∀ {p q s : CutPair}, r p q → r q s → r p s := fun {p q s} hpq hqs ↦ by
    rcases hpq with rfl | hpq'
    · exact hqs
    · rcases hqs with rfl | hqs'
      · exact Or.inr hpq'
      · exact Or.inr (hqs'.trans (subset_union_left.trans hpq'))
  have hcl : ∀ p : CutPair, IsClosed (p.val.2 ∪ {p.val.1}) := fun p ↦ by
    obtain ⟨V, hUo, hVo, _, _, hdisj, hcov⟩ := p.property
    exact (isClosed_and_isConnected_union_singleton hUo hVo hdisj hcov).1
  have hcomplConn : ∀ p : CutPair, IsConnected (p.val.2)ᶜ := fun p ↦ by
    obtain ⟨V, hUo, hVo, _, _, hdisj, hcov⟩ := p.property
    exact isConnected_compl_cutSide hUo hVo hdisj hcov
  let p₀ : CutPair := ⟨(x₀, U₀), V₀, hU₀o, hV₀o, hU₀ne, hV₀ne, hUV₀disj, hUV₀cov⟩
  let Chains : Set (Set CutPair) := {C | p₀ ∈ C ∧ IsChain r C}
  have hZorn : ∃ C ∈ Chains, ∀ D ∈ Chains, C ⊆ D → D = C := by
    obtain ⟨C, hCmax⟩ := zorn_subset Chains fun 𝒞 h𝒞 h𝒞ch ↦ by
      by_cases hne : 𝒞.Nonempty
      · refine ⟨⋃₀ 𝒞, ⟨?_, ?_⟩, fun C hC ↦ subset_sUnion_of_mem hC⟩
        · obtain ⟨C, hC⟩ := hne
          exact mem_sUnion.mpr ⟨C, hC, (h𝒞 hC).1⟩
        · intro p hp q hq hne'
          obtain ⟨C₁, hC₁, hpC₁⟩ := mem_sUnion.mp hp
          obtain ⟨C₂, hC₂, hqC₂⟩ := mem_sUnion.mp hq
          rcases h𝒞ch.total hC₁ hC₂ with hsub | hsub
          · exact (h𝒞 hC₂).2 (hsub hpC₁) hqC₂ hne'
          · exact (h𝒞 hC₁).2 hpC₁ (hsub hqC₂) hne'
      · have h𝒞e : 𝒞 = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun C hC ↦ hne ⟨C, hC⟩
        subst h𝒞e
        refine ⟨{p₀}, ⟨rfl, fun _ ha _ hb hne' ↦ absurd (ha.trans hb.symm) hne'⟩,
          fun _ h ↦ False.elim h⟩
    exact ⟨C, hCmax.prop, fun D hD hsub ↦ (hCmax.le_of_ge hD hsub).antisymm hsub⟩
  obtain ⟨C, ⟨hp₀C, hCch⟩, hCmax⟩ := hZorn
  classical
  have htot : ∀ {p q : CutPair}, p ∈ C → q ∈ C → r p q ∨ r q p := fun {p q} hp hq ↦
    if h : p = q then Or.inl (Or.inl h) else hCch hp hq h
  have hstep : ∀ (p : CutPair) (y : X), y ∈ p.val.2 → ¬ IsConnected ({y}ᶜ : Set X) →
      ∃ q : CutPair, q.val.1 = y ∧ q.val.2 ∪ {y} ⊆ p.val.2 := by
    intro p y hy hnc
    obtain ⟨A, B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩ :=
      (not_isConnected_compl_singleton_iff y).mp hnc
    have hdisj : (p.val.2)ᶜ ∩ (A ∩ B) = ∅ := by
      ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ hA hB; exact Set.disjoint_left.mp hABdisj hA hB
    have hsub : (p.val.2)ᶜ ⊆ A ∪ B := by
      rw [hABcov]; intro z hz hzy; exact hz (hzy ▸ hy)
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hcomplConn p).2 A B hAo hBo hsub hdisj
        with hsubA | hsubB
    · refine ⟨⟨(y, B), A, hBo, hAo, hBne, hAne, hABdisj.symm, by rw [union_comm, hABcov]⟩,
        rfl, ?_⟩
      rintro z (hzB | rfl)
      · by_contra hzU
        exact Set.disjoint_left.mp hABdisj (hsubA hzU) hzB
      · exact hy
    · refine ⟨⟨(y, A), B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩, rfl, ?_⟩
      rintro z (hzA | rfl)
      · by_contra hzU
        exact Set.disjoint_left.mp hABdisj hzA (hsubB hzU)
      · exact hy
  by_cases hhasMax : ∃ m ∈ C, ∀ p ∈ C, r p m
  · obtain ⟨m, _, hmMax⟩ := hhasMax
    obtain ⟨_, _, _, ⟨e, heM⟩, _, _, _⟩ := m.property
    have heU₀ : e ∈ U₀ := by
      rcases hmMax p₀ hp₀C with rfl | hsub
      · exact heM
      · exact hsub (Or.inl heM)
    refine ⟨e, heU₀, ?_⟩
    by_contra hnc
    obtain ⟨q, hq1, hqsub⟩ := hstep m e heM hnc
    have hqNotC : q ∉ C := by
      intro hqC
      rcases hmMax q hqC with hqm | hmq
      · obtain ⟨V, _, _, _, _, _, hcov⟩ := m.property
        have hmem : e ∈ m.val.2 ∪ V := Or.inl heM
        rw [hcov] at hmem
        exact hmem (hq1.symm.trans (congrArg (fun p : CutPair ↦ p.val.1) hqm))
      · have : m.val.1 ∈ m.val.2 := hqsub (Or.inl (hmq (Or.inr rfl)))
        obtain ⟨V, _, _, _, _, _, hcov⟩ := m.property
        have hmem : m.val.1 ∈ m.val.2 ∪ V := Or.inl this
        rw [hcov] at hmem
        exact hmem rfl
    have hC' : insert q C ∈ Chains := by
      refine ⟨mem_insert_of_mem q hp₀C, ?_⟩
      intro a ha b hb _
      rcases mem_insert_iff.mp ha with rfl | haC <;>
      rcases mem_insert_iff.mp hb with rfl | hbC
      · exact Or.inl (hr_refl _)
      · exact Or.inr (hr_trans (hmMax b hbC) (Or.inr (hq1 ▸ hqsub)))
      · exact Or.inl (hr_trans (hmMax a haC) (Or.inr (hq1 ▸ hqsub)))
      · exact htot haC hbC
    exact hqNotC ((hCmax (insert q C) hC' (subset_insert q C)) ▸ mem_insert q C)
  · push Not at hhasMax
    have hlt : ∀ p ∈ C, ∃ q ∈ C, q.val.2 ∪ {q.val.1} ⊆ p.val.2 := by
      intro p hpC
      obtain ⟨q, hqC, hnot⟩ := hhasMax p hpC
      rcases htot hpC hqC with hpq | hqp
      · rcases hpq with rfl | hsub
        · exact absurd (hr_refl p) hnot
        · exact ⟨q, hqC, hsub⟩
      · exact absurd hqp hnot
    have : Nonempty C := ⟨⟨p₀, hp₀C⟩⟩
    have hdir : Directed (· ⊇ ·) (fun p : C ↦ p.val.val.2 ∪ {p.val.val.1}) := by
      intro p q
      rcases htot p.property q.property with hpq | hqp
      · refine ⟨q, ?_, subset_rfl⟩
        rcases hpq with h | hsub
        · simp only [h, union_singleton, ge_iff_le, Std.le_refl]
        · exact hsub.trans subset_union_left
      · refine ⟨p, subset_rfl, ?_⟩
        rcases hqp with h | hsub
        · simp only [h, union_singleton, ge_iff_le, Std.le_refl]
        · exact hsub.trans subset_union_left
    obtain ⟨e, heInter⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun p : C ↦ p.val.val.2 ∪ {p.val.val.1}) hdir
      (fun p ↦ ⟨p.val.val.1, Or.inr rfl⟩)
      (fun p ↦ (hcl p.val).isCompact) (fun p ↦ hcl p.val)
    have heAll : ∀ p ∈ C, e ∈ p.val.2 := by
      intro p hpC
      obtain ⟨q, hqC, hqsub⟩ := hlt p hpC
      exact hqsub (mem_iInter.mp heInter ⟨q, hqC⟩)
    refine ⟨e, heAll p₀ hp₀C, ?_⟩
    by_contra hnc
    obtain ⟨A, B, hAo, hBo, hAne, hBne, hABdisj, hABcov⟩ :=
      (not_isConnected_compl_singleton_iff e).mp hnc
    have hside : ∀ p ∈ C, (p.val.2)ᶜ ⊆ A ∨ (p.val.2)ᶜ ⊆ B := by
      intro p hpC
      have hdisj : (p.val.2)ᶜ ∩ (A ∩ B) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ hA hB; exact Set.disjoint_left.mp hABdisj hA hB
      have hsub : (p.val.2)ᶜ ⊆ A ∪ B := by
        rw [hABcov]; intro z hz hze; exact hz (hze ▸ heAll p hpC)
      exact isPreconnected_iff_subset_of_disjoint_open'.mp (hcomplConn p).2 A B hAo hBo hsub hdisj
    have hneCompl : ∀ p : CutPair, ((p.val.2)ᶜ).Nonempty := fun p ↦ ⟨p.val.1, fun h ↦ by
      obtain ⟨V, _, _, _, _, _, hcov⟩ := p.property
      have : p.val.1 ∈ p.val.2 ∪ V := Or.inl h; rw [hcov] at this; exact this rfl⟩
    have hmonoCompl : ∀ {p q : CutPair}, r p q → (p.val.2)ᶜ ⊆ (q.val.2)ᶜ := fun hpq ↦
      hpq.elim (fun h ↦ h ▸ subset_rfl) fun hsub ↦
        compl_subset_compl.mpr (subset_union_left.trans hsub)
    have hnoMix : ∀ {p q : CutPair}, p ∈ C → q ∈ C → (p.val.2)ᶜ ⊆ A → (q.val.2)ᶜ ⊆ B → False :=
      fun {p q} hp hq hA hB ↦ (htot hp hq).elim
        (fun hpq ↦ let ⟨z, hz⟩ := hneCompl p
          Set.disjoint_left.mp hABdisj (hA hz) (hB (hmonoCompl hpq hz)))
        (fun hqp ↦ let ⟨z, hz⟩ := hneCompl q
          Set.disjoint_left.mp hABdisj (hA (hmonoCompl hqp hz)) (hB hz))
    have hsame : (∀ p ∈ C, (p.val.2)ᶜ ⊆ A) ∨ (∀ p ∈ C, (p.val.2)ᶜ ⊆ B) :=
      (hside p₀ hp₀C).elim
        (fun hA₀ ↦ Or.inl fun p hpC ↦ (hside p hpC).resolve_right (hnoMix hp₀C hpC hA₀))
        (fun hB₀ ↦ Or.inr fun p hpC ↦ (hside p hpC).resolve_left fun hAp ↦ hnoMix hpC hp₀C hAp hB₀)
    have hcontra : ∀ (U' V' : Set X), IsOpen U' → IsOpen V' → U'.Nonempty → V'.Nonempty →
        Disjoint U' V' → U' ∪ V' = {e}ᶜ → (∀ p ∈ C, (p.val.2)ᶜ ⊆ V') → False := by
      intro U' V' hU'o hV'o hU'ne hV'ne hdisj' hcov' hallV'
      let q : CutPair := ⟨(e, U'), V', hU'o, hV'o, hU'ne, hV'ne, hdisj', hcov'⟩
      have hrall : ∀ p ∈ C, r p q := by
        intro p hpC
        refine Or.inr ?_
        rintro z (hzU' | rfl)
        · by_contra hzp
          exact Set.disjoint_left.mp hdisj' hzU' (hallV' p hpC hzp)
        · exact heAll p hpC
      have hqNotC : q ∉ C := fun hqC ↦
        hhasMax q hqC |> fun ⟨p, hpC, hnot⟩ ↦ hnot (hrall p hpC)
      have hC' : insert q C ∈ Chains := by
        refine ⟨mem_insert_of_mem q hp₀C, ?_⟩
        intro a ha b hb _
        rcases mem_insert_iff.mp ha with rfl | haC <;>
        rcases mem_insert_iff.mp hb with rfl | hbC
        · exact Or.inl (hr_refl _)
        · exact Or.inr (hrall b hbC)
        · exact Or.inl (hrall a haC)
        · exact htot haC hbC
      exact hqNotC ((hCmax (insert q C) hC' (subset_insert q C)) ▸ mem_insert q C)
    rcases hsame with hallA | hallB
    · exact hcontra B A hBo hAo hBne hAne hABdisj.symm (by rw [union_comm, hABcov]) hallA
    · exact hcontra A B hAo hBo hAne hBne hABdisj hABcov hallB

/-- Moore's theorem: every nondegenerate compact connected Hausdorff space has at least two
distinct non-cut points. -/
lemma exists_two_nonCutPoints {X : Type} [TopologicalSpace X]
    [Nontrivial X] [CompactSpace X] [ConnectedSpace X] [T2Space X] :
    ∃ a b : X, a ≠ b ∧ IsConnected ({a}ᶜ : Set X) ∧ IsConnected ({b}ᶜ : Set X) := by
  by_cases hcut : ∃ x : X, ¬ IsConnected ({x}ᶜ : Set X)
  · obtain ⟨x, hx⟩ := hcut
    obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
      (not_isConnected_compl_singleton_iff x).mp hx
    obtain ⟨a, haU, haNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
    obtain ⟨b, hbV, hbNC⟩ :=
      exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
    exact ⟨a, b, fun h ↦ Set.disjoint_left.mp hdisj haU (h ▸ hbV), haNC, hbNC⟩
  · push Not at hcut
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    exact ⟨a, b, hab, hcut a, hcut b⟩

/-! ### Step 3: Arc characterization via separation order and monotone Urysohn sum -/

/-- If a compact space carries a linear order whose open rays `Iio x` and `Ioi x` are open,
then its topology equals the order topology. -/
lemma orderTopology_of_compact_open_rays {K : Type} [t : TopologicalSpace K]
    [CompactSpace K] [LinearOrder K]
    (hLo : ∀ x : K, IsOpen (Iio x)) (hRo : ∀ x : K, IsOpen (Ioi x)) :
    OrderTopology K := by
  let tOrd : TopologicalSpace K := Preorder.topology K
  have hOrd : @OrderTopology K tOrd _ := ⟨rfl⟩
  have hOrdT2 : @T2Space K tOrd := @OrderClosedTopology.to_t2Space K tOrd _ _
  have hcontId : @Continuous K K t tOrd id := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨x, rfl | rfl⟩
    · exact hRo x
    · exact hLo x
  let idHomeo : @Homeomorph K K t tOrd :=
    @Continuous.homeoOfEquivCompactToT2 K K t tOrd _ hOrdT2 (Equiv.refl K) hcontId
  exact @OrderTopology.mk K t _ (by
    ext U
    exact @Homeomorph.isOpen_preimage K K t tOrd idHomeo U)

/-- On a linearly ordered space with an `OrderTopology`, minimum `a`, and maximum `b`,
for any `p < q` there is a continuous monotone function `h : K → ℝ` into `[0, 1]` that is `0` on
`Iic p` and `1` on `Ici q`. -/
lemma exists_monotone_urysohn_of_orderTopology {K : Type} [TopologicalSpace K]
    [LinearOrder K] [OrderTopology K]
    {a b : K} (haMin : ∀ x : K, a ≤ x) (hbMax : ∀ x : K, x ≤ b)
    {p q : K} (hpq : p < q) :
    ∃ h : K → ℝ, Continuous h ∧ Monotone h ∧ (∀ x, 0 ≤ h x ∧ h x ≤ 1) ∧
      (∀ x ≤ p, h x = 0) ∧ (∀ x, q ≤ x → h x = 1) := by
  have hdisj : Disjoint (Iic p) (Ici q) := by
    rw [Set.disjoint_left]
    intro z hzp hzq
    exact not_lt_of_ge (le_trans hzq hzp) hpq
  obtain ⟨g, hg0, hg1, hgrange⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_Iic isClosed_Ici hdisj
  let h : K → ℝ := fun x ↦ sSup (g '' Iic x)
  have hneI : ∀ x : K, (g '' Iic x).Nonempty := fun x ↦ ⟨g a, a, haMin x, rfl⟩
  have hbdd : ∀ x : K, BddAbove (g '' Iic x) := fun x ↦
    ⟨1, by rintro _ ⟨y, _, rfl⟩; exact (hgrange y).2⟩
  have hmono : Monotone h := fun x y hxy ↦
    csSup_le_csSup (hbdd y) (hneI x) (image_mono (Iic_subset_Iic.mpr hxy))
  have hrange : ∀ x : K, 0 ≤ h x ∧ h x ≤ 1 := fun x ↦
    ⟨le_trans (hgrange a).1 (le_csSup (hbdd x) ⟨a, haMin x, rfl⟩),
     csSup_le (hneI x) (by rintro _ ⟨y, _, rfl⟩; exact (hgrange y).2)⟩
  have hzero : ∀ x ≤ p, h x = 0 := fun x hxp ↦
    le_antisymm (csSup_le (hneI x) (by
      rintro _ ⟨y, hyx, rfl⟩
      have hgy : g y = 0 := hg0 (le_trans hyx hxp)
      exact le_of_eq hgy)) (hrange x).1
  have hone : ∀ x, q ≤ x → h x = 1 := fun x hqx ↦
    le_antisymm (hrange x).2 (by
      have hgq : g q = 1 := hg1 (le_refl q)
      rw [← hgq]
      exact le_csSup (hbdd x) ⟨q, hqx, rfl⟩)
  have hcont : Continuous h := by
    rw [continuous_iff_continuousAt]
    intro x
    rw [Metric.continuousAt_iff']
    intro ε hε
    have hlow : ∃ W₁ : Set K, IsOpen W₁ ∧ x ∈ W₁ ∧ ∀ z ∈ W₁, h x - ε < h z := by
      have hlt : h x - ε < sSup (g '' Iic x) := by dsimp only [h]; linarith
      obtain ⟨_, ⟨y₀, hy₀x, rfl⟩, hy₀gt⟩ := (lt_csSup_iff (hbdd x) (hneI x)).mp hlt
      rcases eq_or_lt_of_le hy₀x with hy₀eq | hy₀lt
      · refine ⟨g ⁻¹' Ioi (h x - ε), isOpen_Ioi.preimage g.continuous, hy₀eq ▸ hy₀gt,
          fun z hz ↦ ?_⟩
        exact lt_of_lt_of_le hz (le_csSup (hbdd z) ⟨z, le_rfl, rfl⟩)
      · refine ⟨Ioi y₀, isOpen_Ioi, hy₀lt, fun z hz ↦ ?_⟩
        exact lt_of_lt_of_le hy₀gt (le_csSup (hbdd z) ⟨y₀, le_of_lt hz, rfl⟩)
    have hhigh : ∃ W₂ : Set K, IsOpen W₂ ∧ x ∈ W₂ ∧ ∀ z ∈ W₂, h z < h x + ε := by
      by_cases hxb : x = b
      · subst hxb
        exact ⟨univ, isOpen_univ, trivial, fun z _ ↦ lt_of_le_of_lt (hmono (hbMax z))
          (by linarith)⟩
      · have hxg : g x < h x + ε / 2 :=
          lt_of_le_of_lt (le_csSup (hbdd x) ⟨x, le_rfl, rfl⟩) (by linarith)
        have hGmem : g ⁻¹' Iio (h x + ε / 2) ∈ 𝓝 x :=
          (isOpen_Iio.preimage g.continuous).mem_nhds hxg
        obtain ⟨x', hx'gt, hIsub⟩ :=
          exists_Ico_subset_of_mem_nhds hGmem ⟨b, lt_of_le_of_ne (hbMax x) hxb⟩
        refine ⟨Iio x', isOpen_Iio, hx'gt, fun z hz ↦ ?_⟩
        have hle : h z ≤ h x + ε / 2 := by
          apply csSup_le (hneI z)
          rintro _ ⟨y, hyz, rfl⟩
          by_cases hyx : y ≤ x
          · exact le_trans (le_csSup (hbdd x) ⟨y, hyx, rfl⟩) (by linarith)
          · exact le_of_lt (hIsub ⟨le_of_not_ge hyx, lt_of_le_of_lt hyz hz⟩)
        linarith
    obtain ⟨W₁, hW₁o, hxW₁, hW₁⟩ := hlow
    obtain ⟨W₂, hW₂o, hxW₂, hW₂⟩ := hhigh
    refine Filter.mem_of_superset ((hW₁o.inter hW₂o).mem_nhds ⟨hxW₁, hxW₂⟩) fun z hz ↦ ?_
    change dist (h z) (h x) < ε
    rw [Real.dist_eq, abs_lt]
    exact ⟨by linarith [hW₁ z hz.1], by linarith [hW₂ z hz.2]⟩
  exact ⟨h, hcont, hmono, hrange, hzero, hone⟩

/-- A compact connected metrizable space with an `OrderTopology`, minimum `a`, and maximum `b`
(`a < b`) is homeomorphic to `unitInterval` sending `a ↦ 0` and `b ↦ 1`. -/
lemma exists_homeomorph_unitInterval_of_orderTopology {K : Type} [TopologicalSpace K]
    [CompactSpace K] [ConnectedSpace K] [TopologicalSpace.MetrizableSpace K]
    [LinearOrder K] [OrderTopology K]
    {a b : K} (hab : a < b) (haMin : ∀ x : K, a ≤ x) (hbMax : ∀ x : K, x ≤ b) :
    ∃ e : K ≃ₜ unitInterval, e a = 0 ∧ e b = 1 := by
  have _ : DenselyOrdered K := ⟨fun x y hxy ↦ by
    by_contra hno
    push Not at hno
    have heq : Iic x = Iio y := by
      ext z
      exact ⟨fun hzx ↦ lt_of_le_of_lt hzx hxy, fun hzy ↦ by
        by_contra hnot
        exact not_lt_of_ge (hno z (lt_of_not_ge hnot)) hzy⟩
    have hclopen : IsClopen (Iic x) := ⟨isClosed_Iic, heq ▸ isOpen_Iio⟩
    rcases isClopen_iff.mp hclopen with hempty | huniv
    · have : x ∈ (∅ : Set K) := hempty ▸ (le_refl x)
      exact this
    · have hy : y ∈ Iic x := by rw [huniv]; trivial
      exact not_lt_of_ge hy hxy⟩
  have _ : TopologicalSpace.SeparableSpace K := inferInstance
  obtain ⟨D, hDcount, hDdense⟩ := TopologicalSpace.exists_countable_dense K
  let Pairs : Type := {pq : K × K // pq.1 ∈ D ∧ pq.2 ∈ D ∧ pq.1 < pq.2}
  have : Countable Pairs := by
    have _ : Countable ↥D := hDcount.to_subtype
    have hinj : Injective (fun r : Pairs ↦ (⟨r.val.1, r.property.1⟩, ⟨r.val.2, r.property.2.1⟩) :
        Pairs → ↥D × ↥D) := fun r₁ r₂ h ↦ Subtype.ext (Prod.ext
      (congrArg (fun z : ↥D × ↥D ↦ z.1.val) h) (congrArg (fun z : ↥D × ↥D ↦ z.2.val) h))
    exact hinj.countable
  have hPairsNe : Nonempty Pairs := by
    obtain ⟨m, ham, hmb⟩ := exists_between hab
    obtain ⟨d₁, hd₁I, hd₁D⟩ := hDdense.inter_open_nonempty (Ioo a m) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between ham; exact ⟨z, hz1, hz2⟩)
    obtain ⟨d₂, hd₂I, hd₂D⟩ := hDdense.inter_open_nonempty (Ioo m b) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hmb; exact ⟨z, hz1, hz2⟩)
    exact ⟨⟨(d₁, d₂), hd₁D, hd₂D, lt_trans hd₁I.2 hd₂I.1⟩⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat Pairs
  choose hfn hcont hmono hrange hzero hone using fun n : ℕ ↦
    exists_monotone_urysohn_of_orderTopology haMin hbMax (enum n).property.2.2
  let w : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ (n + 1)
  have hw_pos : ∀ n, 0 < w n := fun n ↦ pow_pos (by norm_num) _
  have hw_summable : Summable w :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).comp_injective Nat.succ_injective
  have hw_tsum : ∑' n : ℕ, w n = 1 := by
    have h1 : (∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1)) = (1 / 2 : ℝ) * ∑' n : ℕ, (1 / 2 : ℝ) ^ n := by
      simp_rw [pow_succ']
      exact tsum_mul_left
    rw [show w = fun n ↦ (1 / 2 : ℝ) ^ (n + 1) from rfl, h1, tsum_geometric_two]
    norm_num
  let fReal : K → ℝ := fun x ↦ ∑' n : ℕ, w n * hfn n x
  have hf_summable : ∀ x : K, Summable fun n ↦ w n * hfn n x := fun x ↦
    Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1)
      (fun n ↦ mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2) hw_summable
  have hf_cont : Continuous fReal :=
    continuous_tsum (fun n ↦ continuous_const.mul (hcont n)) hw_summable fun n x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1)]
      exact mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2
  have hf_a : fReal a = 0 := by
    have : (fun n : ℕ ↦ w n * hfn n a) = fun _ ↦ 0 := funext fun n ↦ by
      rw [hzero n a (haMin _), mul_zero]
    simp only [this, tsum_zero, fReal]
  have hf_b : fReal b = 1 := by
    have : (fun n : ℕ ↦ w n * hfn n b) = w := funext fun n ↦ by
      rw [hone n b (hbMax _), mul_one]
    simp only [this, hw_tsum, fReal]
  have hf_range : ∀ x : K, fReal x ∈ unitInterval := fun x ↦ by
    refine ⟨tsum_nonneg fun n ↦ mul_nonneg (le_of_lt (hw_pos n)) (hrange n x).1, ?_⟩
    rw [← hw_tsum]
    exact (hf_summable x).tsum_le_tsum
      (fun n ↦ mul_le_of_le_one_right (le_of_lt (hw_pos n)) (hrange n x).2) hw_summable
  have hf_strictMono : StrictMono fReal := by
    intro x y hxy
    obtain ⟨m, hxm, hmy⟩ := exists_between hxy
    obtain ⟨d₁, hd₁I, hd₁D⟩ := hDdense.inter_open_nonempty (Ioo x m) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hxm; exact ⟨z, hz1, hz2⟩)
    obtain ⟨d₂, hd₂I, hd₂D⟩ := hDdense.inter_open_nonempty (Ioo m y) isOpen_Ioo
      (by obtain ⟨z, hz1, hz2⟩ := exists_between hmy; exact ⟨z, hz1, hz2⟩)
    obtain ⟨n₀, hn₀⟩ := henum ⟨(d₁, d₂), hd₁D, hd₂D, lt_trans hd₁I.2 hd₂I.1⟩
    have hlt0 : w n₀ * hfn n₀ x < w n₀ * hfn n₀ y := by
      have hx0 : hfn n₀ x = 0 := hzero n₀ x (by rw [hn₀]; exact le_of_lt hd₁I.1)
      have hy1 : hfn n₀ y = 1 := hone n₀ y (by rw [hn₀]; exact le_of_lt hd₂I.2)
      rw [hx0, hy1, mul_zero, mul_one]
      exact hw_pos n₀
    exact (hf_summable x).tsum_lt_tsum (i := n₀)
      (fun n ↦ mul_le_mul_of_nonneg_left (hmono n (le_of_lt hxy)) (le_of_lt (hw_pos n)))
      hlt0 (hf_summable y)
  let f : K → unitInterval := fun x ↦ ⟨fReal x, hf_range x⟩
  have hfC : Continuous f := hf_cont.subtype_mk hf_range
  have hfInj : Injective f := fun x y h ↦ hf_strictMono.injective (congrArg Subtype.val h)
  have hfSurj : Surjective f := by
    intro ⟨t, ht0, ht1⟩
    have hconn : IsPreconnected (fReal '' univ) :=
      isPreconnected_univ.image fReal hf_cont.continuousOn
    obtain ⟨x, _, hfx⟩ := hconn.Icc_subset ⟨a, trivial, hf_a⟩ ⟨b, trivial, hf_b⟩ ⟨ht0, ht1⟩
    exact ⟨x, Subtype.ext hfx⟩
  let e : K ≃ₜ unitInterval :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hfInj, hfSurj⟩) hfC
  exact ⟨e, Subtype.ext hf_a, Subtype.ext hf_b⟩

/-- A compact connected metrizable space `K` with distinct points `a, b` such that every
`x ∈ K \ {a, b}` separates `a` from `b` is homeomorphic to `[0, 1]` sending `a ↦ 0, b ↦ 1`. -/
lemma exists_homeomorph_unitInterval_of_two_endpoints {K : Type} [TopologicalSpace K]
    [CompactSpace K] [ConnectedSpace K] [TopologicalSpace.MetrizableSpace K]
    {a b : K} (hab : a ≠ b)
    (hsep : ∀ x : K, x ≠ a → x ≠ b →
      ∃ U V : Set K, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧ a ∈ U ∧ b ∈ V) :
    ∃ e : K ≃ₜ unitInterval, e a = 0 ∧ e b = 1 := by
  have _ : T2Space K := inferInstance
  have hchoose : ∀ x : K, ∃ L R : Set K,
      IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ L ∪ R = {x}ᶜ ∧
      (x ≠ a → a ∈ L) ∧ (x ≠ b → b ∈ R) ∧ (x = a → L = ∅) ∧ (x = b → R = ∅) := by
    intro x
    by_cases hxa : x = a
    · exact ⟨∅, {x}ᶜ, isOpen_empty, isClosed_singleton.isOpen_compl, empty_disjoint _,
        empty_union _, fun h ↦ absurd hxa h, fun _ ↦ hxa ▸ hab.symm, fun _ ↦ rfl,
        fun h ↦ absurd (hxa.symm.trans h) hab⟩
    · by_cases hxb : x = b
      · exact ⟨{x}ᶜ, ∅, isClosed_singleton.isOpen_compl, isOpen_empty, disjoint_empty _,
          union_empty _, fun _ ↦ hxb ▸ hab, fun h ↦ absurd hxb h,
          fun h ↦ absurd (hxb.symm.trans h) hab.symm, fun _ ↦ rfl⟩
      · obtain ⟨U, V, hUo, hVo, hdisj, hcov, haU, hbV⟩ := hsep x hxa hxb
        exact ⟨U, V, hUo, hVo, hdisj, hcov, fun _ ↦ haU, fun _ ↦ hbV,
          fun h ↦ absurd h hxa, fun h ↦ absurd h hxb⟩
  choose L R hLo hRo hLRdisj hLRcov haL hbR hLa hRb using hchoose
  have hLconn : ∀ x : K, IsConnected (L x ∪ {x}) := fun x ↦
    (isClosed_and_isConnected_union_singleton (hLo x) (hRo x) (hLRdisj x) (hLRcov x)).2
  have hRconn : ∀ x : K, IsConnected (R x ∪ {x}) := fun x ↦
    (isClosed_and_isConnected_union_singleton (hRo x) (hLo x) (hLRdisj x).symm
      (by rw [union_comm, hLRcov x])).2
  have hL_sub : ∀ {x y : K}, x ∈ L y → L x ∪ {x} ⊆ L y := by
    intro x y hxy
    have hne : x ≠ y := fun h ↦ by
      have : y ∈ L y ∪ R y := Or.inl (h ▸ hxy)
      rw [hLRcov y] at this
      exact this rfl
    by_cases hxa : x = a
    · rw [hLa x hxa, empty_union, singleton_subset_iff]
      exact hxy
    · have hsub : L x ∪ {x} ⊆ L y ∪ R y := by
        rw [hLRcov y]
        rintro z (hzL | hzx) hzy
        · have hyL : y ∈ L x := hzy ▸ hzL
          have hsubR : R y ∪ {y} ⊆ L x ∪ R x := by
            rw [hLRcov x]
            rintro w (hwR | hwy) hwx
            · exact Set.disjoint_left.mp (hLRdisj y) hxy (hwx ▸ hwR)
            · exact hne (hwx.symm.trans hwy)
          have hdisjR : (R y ∪ {y}) ∩ (L x ∩ R x) = ∅ := by
            ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
            intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj x) h1 h2
          rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hRconn y).2 (L x) (R x)
              (hLo x) (hRo x) hsubR hdisjR with hsubL | hsubR'
          · by_cases hyb : y = b
            · have hbLx : b ∈ L x := hyb ▸ hsubL (Or.inr rfl)
              exact Set.disjoint_left.mp (hLRdisj x) hbLx (hbR x (hyb ▸ hne))
            · have hbLx : b ∈ L x := hsubL (Or.inl (hbR y hyb))
              by_cases hxb : x = b
              · have : b ∈ L x ∪ R x := Or.inl hbLx
                rw [hLRcov x] at this
                exact this hxb.symm
              · exact Set.disjoint_left.mp (hLRdisj x) hbLx (hbR x hxb)
          · exact Set.disjoint_left.mp (hLRdisj x) hyL (hsubR' (Or.inr rfl))
        · exact hne (hzx.symm.trans hzy)
      have hdisj : (L x ∪ {x}) ∩ (L y ∩ R y) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj y) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hLconn x).2 (L y) (R y)
          (hLo y) (hRo y) hsub hdisj with hsubL | hsubR
      · exact hsubL
      · exact False.elim (Set.disjoint_left.mp (hLRdisj y) hxy (hsubR (Or.inr rfl)))
  have hmemL_iff_memR : ∀ {x y : K}, x ∈ L y ↔ y ∈ R x := by
    intro x y
    constructor
    · intro hxy
      have hne : x ≠ y := fun h ↦ by
        have : y ∈ L y ∪ R y := Or.inl (h ▸ hxy)
        rw [hLRcov y] at this
        exact this rfl
      have hyin : y ∈ L x ∪ R x := by rw [hLRcov x]; exact hne.symm
      exact hyin.resolve_left fun hyx ↦ by
        have : y ∈ L y ∪ R y := Or.inl (hL_sub hxy (Or.inl hyx))
        rw [hLRcov y] at this
        exact this rfl
    · intro hyx
      have hne : x ≠ y := fun h ↦ by
        have : x ∈ L x ∪ R x := Or.inr (h ▸ hyx)
        rw [hLRcov x] at this
        exact this rfl
      have hxin : x ∈ L y ∪ R y := by rw [hLRcov y]; exact hne
      refine hxin.resolve_right fun hxyR ↦ ?_
      have hsub : L y ∪ {y} ⊆ L x ∪ R x := by
        rw [hLRcov x]
        rintro z (hzL | hzy) hzx
        · exact Set.disjoint_left.mp (hLRdisj y) (hzx ▸ hzL) hxyR
        · exact hne (hzx.symm.trans hzy)
      have hdisj : (L y ∪ {y}) ∩ (L x ∩ R x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hLRdisj x) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp (hLconn y).2 (L x) (R x)
          (hLo x) (hRo x) hsub hdisj with hsubL | hsubR
      · exact Set.disjoint_left.mp (hLRdisj x) (hsubL (Or.inr rfl)) hyx
      · by_cases hya : y = a
        · exact Set.disjoint_left.mp (hLRdisj x) (haL x (hya ▸ hne)) (hya ▸ hyx)
        · have haRx : a ∈ R x := hsubR (Or.inl (haL y hya))
          by_cases hxa : x = a
          · have : a ∈ L x ∪ R x := Or.inr haRx
            rw [hLRcov x] at this
            exact this hxa.symm
          · exact Set.disjoint_left.mp (hLRdisj x) (haL x hxa) haRx
  classical
  let linOrd : LinearOrder K :=
    { le := fun x y ↦ x = y ∨ x ∈ L y
      lt := fun x y ↦ x ∈ L y
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun x y z hxy hyz ↦ by
        rcases hxy with rfl | hxy'
        · exact hyz
        · rcases hyz with rfl | hyz'
          · exact Or.inr hxy'
          · exact Or.inr (hL_sub hyz' (Or.inl hxy'))
      lt_iff_le_not_ge := fun x y ↦ by
        constructor
        · intro hxy
          refine ⟨Or.inr hxy, ?_⟩
          rintro (hyxEq | hyx)
          · have : y ∈ L y ∪ R y := Or.inl (hyxEq ▸ hxy)
            rw [hLRcov y] at this
            exact this rfl
          · have hmem : x ∈ L x ∪ R x := Or.inl (hL_sub hyx (Or.inl hxy))
            rw [hLRcov x] at hmem
            exact hmem rfl
        · rintro ⟨rfl | hxy, hnot⟩
          · exact False.elim (hnot (Or.inl rfl))
          · exact hxy
      le_antisymm := fun x y hxy hyx ↦ by
        rcases hxy with rfl | hxy'
        · rfl
        · rcases hyx with rfl | hyx'
          · rfl
          · have hmem : x ∈ L x ∪ R x := Or.inl (hL_sub hyx' (Or.inl hxy'))
            rw [hLRcov x] at hmem
            exact False.elim (hmem rfl)
      le_total := fun x y ↦ by
        by_cases hxy : x = y
        · exact Or.inl (Or.inl hxy)
        · have : x ∈ L y ∪ R y := by rw [hLRcov y]; exact hxy
          rcases this with hL | hR
          · exact Or.inl (Or.inr hL)
          · exact Or.inr (Or.inr (hmemL_iff_memR.mpr hR))
      toDecidableLE := Classical.decRel _ }
  let _ : LinearOrder K := linOrd
  have _ : OrderTopology K := orderTopology_of_compact_open_rays hLo fun x ↦ by
    have heq : Ioi x = R x := by
      ext z
      exact hmemL_iff_memR
    rw [heq]
    exact hRo x
  have haMin : ∀ x : K, a ≤ x := fun x ↦
    if h : x = a then Or.inl h.symm else Or.inr (haL x h)
  have hbMax : ∀ x : K, x ≤ b := fun x ↦
    if h : x = b then Or.inl h else Or.inr (hmemL_iff_memR.mpr (hbR x h))
  exact exists_homeomorph_unitInterval_of_orderTopology (lt_of_le_of_ne (haMin b) hab) haMin hbMax

/-! ### Step 4: 3-non-cut-point decomposition and gluing into `SimpleTriod` -/

/-- Embedding of `unitInterval` into `SimpleTriod` along branch `0`, `1`, or `2`. -/
def triodBranchMap (i : Fin 3) (t : unitInterval) : ↥SimpleTriod :=
  match i with
  | 0 => ⟨(t.val, 0), Or.inl ⟨t.property.1, t.property.2, rfl⟩⟩
  | 1 => ⟨(-t.val, 0), Or.inr (Or.inl
      ⟨by linarith [t.property.2], by linarith [t.property.1], rfl⟩)⟩
  | 2 => ⟨(0, t.val), Or.inr (Or.inr ⟨rfl, t.property.1, t.property.2⟩)⟩

lemma continuous_triodBranchMap (i : Fin 3) : Continuous (triodBranchMap i) := by
  fin_cases i
  · exact (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  · exact (continuous_subtypeVal.neg.prodMk continuous_const).subtype_mk _
  · exact (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

lemma triodBranchMap_zero (i : Fin 3) : triodBranchMap i 0 = triodCenter := by
  fin_cases i <;> exact Subtype.ext (by simp [triodBranchMap, triodCenter])

lemma triodBranchMap_inj {i j : Fin 3} {t s : unitInterval}
    (h : triodBranchMap i t = triodBranchMap j s) :
    (i = j ∧ t = s) ∨ (t = 0 ∧ s = 0) := by
  have hv := congrArg Subtype.val h
  fin_cases i <;> fin_cases j <;> simp only [triodBranchMap, Prod.mk.injEq] at hv
  · exact Or.inl ⟨rfl, Subtype.ext hv.1⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    have hs0 : (s : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hs0⟩
  · exact Or.inr ⟨Subtype.ext hv.1, Subtype.ext hv.2.symm⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    have hs0 : (s : ℝ) = 0 := by linarith [t.property.1, s.property.1, hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hs0⟩
  · exact Or.inl ⟨rfl, Subtype.ext (by linarith [hv.1])⟩
  · have ht0 : (t : ℝ) = 0 := by linarith [hv.1]
    exact Or.inr ⟨Subtype.ext ht0, Subtype.ext hv.2.symm⟩
  · exact Or.inr ⟨Subtype.ext hv.2, Subtype.ext hv.1.symm⟩
  · have hs0 : (s : ℝ) = 0 := by linarith [hv.1]
    exact Or.inr ⟨Subtype.ext hv.2, Subtype.ext hs0⟩
  · exact Or.inl ⟨rfl, Subtype.ext hv.2⟩

/-- Tip-separation data for a compact connected Hausdorff space with exactly 3 non-cut points. -/
structure ThreeTipData {X : Type} [TopologicalSpace X] (e : Fin 3 → X) where
  /-- The `i`-th tip branch: `e i` together with points separating `e i` from `{e j | j ≠ i}`. -/
  B : Fin 3 → Set X
  /-- Open tip-side of `x ∈ B i \ {e i}` containing `e i`. -/
  Utip : Fin 3 → X → Set X
  /-- Open complementary side of `x ∈ B i \ {e i}` containing `{e j | j ≠ i}`. -/
  Vtip : Fin 3 → X → Set X
  /-- Open interior `⋃_{x ∈ B i \ {e i}} Utip i x` of the `i`-th branch. -/
  O : Fin 3 → Set X
  hBcov : ∀ x : X, ∃ i : Fin 3, x ∈ B i
  heiB : ∀ i : Fin 3, e i ∈ B i
  hB_of_sep : ∀ {i : Fin 3} {x : X} {U V : Set X}, IsOpen U → IsOpen V → Disjoint U V →
    U ∪ V = {x}ᶜ → e i ∈ U → (∀ j : Fin 3, j ≠ i → e j ∈ V) → x ∈ B i
  hUtipo : ∀ i x, IsOpen (Utip i x)
  hVtipo : ∀ i x, IsOpen (Vtip i x)
  hUVtipDisj : ∀ i x, Disjoint (Utip i x) (Vtip i x)
  hUVtipProp : ∀ i x, x ∈ B i → x ≠ e i →
    Utip i x ∪ Vtip i x = {x}ᶜ ∧ e i ∈ Utip i x ∧ ∀ j : Fin 3, j ≠ i → e j ∈ Vtip i x
  hOeq : ∀ i, O i = ⋃ (x : X) (_ : x ∈ B i ∧ x ≠ e i), Utip i x
  hOo : ∀ i, IsOpen (O i)
  hOsubB : ∀ i, O i ⊆ B i
  hOBdisj : ∀ {i j : Fin 3}, i ≠ j → Disjoint (O i) (B j)
  hOOdisj : Pairwise fun i j : Fin 3 ↦ Disjoint (O i) (O j)
  hUtip_chain : ∀ {i : Fin 3} {x y : X}, x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i →
    x ∈ Utip i y → Utip i x ∪ {x} ⊆ Utip i y
  hUtip_total : ∀ {i : Fin 3} {x y : X}, x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i → x ≠ y →
    x ∈ Utip i y ∨ y ∈ Utip i x
  hBdiffSub : ∀ i : Fin 3, (B i \ O i).Subsingleton
  hFfin : ((⋃ i : Fin 3, O i)ᶜ : Set X).Finite

/-- The `i`-th tip branch of a space with 3 distinguished non-cut points `e`. -/
def tipBranch {X : Type} [TopologicalSpace X] (e : Fin 3 → X) (i : Fin 3) : Set X :=
  {x : X | x = e i ∨ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧
    e i ∈ U ∧ ∀ j : Fin 3, j ≠ i → e j ∈ V}

/-- Every point in a compact connected Hausdorff space with exactly 3 non-cut points lies in some
tip branch `tipBranch e i`. -/
lemma mem_tipBranch_exists {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    ∀ x : X, ∃ i : Fin 3, x ∈ tipBranch e i := by
  have _ : Nontrivial X := ⟨⟨e 0, e 1, heInj.ne (by decide)⟩⟩
  intro x
  by_cases hxnc : IsConnected ({x}ᶜ : Set X)
  · obtain ⟨i, rfl⟩ := honly x hxnc
    exact ⟨i, Or.inl rfl⟩
  · obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
      (not_isConnected_compl_singleton_iff x).mp hxnc
    obtain ⟨p, hpU, hpNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
    obtain ⟨q, hqV, hqNC⟩ :=
      exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
    obtain ⟨ip, rfl⟩ := honly p hpNC
    obtain ⟨iq, rfl⟩ := honly q hqNC
    have hipq : ip ≠ iq := fun h ↦ Set.disjoint_left.mp hdisj hpU (h ▸ hqV)
    obtain ⟨ir, hirp, hirq⟩ : ∃ ir : Fin 3, ir ≠ ip ∧ ir ≠ iq := by
      fin_cases ip <;> fin_cases iq
      all_goals first
        | exact absurd rfl hipq
        | exact ⟨0, by decide, by decide⟩
        | exact ⟨1, by decide, by decide⟩
        | exact ⟨2, by decide, by decide⟩
    have hne_ir : e ir ≠ x := fun h ↦ hxnc (h ▸ heNC ir)
    have hirIn : e ir ∈ U ∪ V := by rw [hcov]; exact hne_ir
    rcases hirIn with hirU | hirV
    · refine ⟨iq, Or.inr ⟨V, U, hVo, hUo, hdisj.symm, by rw [union_comm, hcov], hqV, ?_⟩⟩
      intro j hjiq
      fin_cases j <;> fin_cases ip <;> fin_cases iq <;> fin_cases ir <;> simp_all
    · refine ⟨ip, Or.inr ⟨U, V, hUo, hVo, hdisj, hcov, hpU, ?_⟩⟩
      intro j hjip
      fin_cases j <;> fin_cases ip <;> fin_cases iq <;> fin_cases ir <;> simp_all

/-- Construct the `ThreeTipData` decomposition for a compact connected Hausdorff space with
exactly 3 non-cut points. -/
lemma exists_threeTipData {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    Nonempty (ThreeTipData e) := by
  let B : Fin 3 → Set X := tipBranch e
  have hBcov : ∀ x : X, ∃ i : Fin 3, x ∈ B i := mem_tipBranch_exists e heInj heNC honly
  have htipChoose : ∀ (i : Fin 3) (x : X),
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (x ∈ B i → x ≠ e i → U ∪ V = {x}ᶜ ∧ e i ∈ U ∧ ∀ j : Fin 3, j ≠ i → e j ∈ V) := by
    intro i x
    by_cases h : x ∈ B i ∧ x ≠ e i
    · rcases h.1 with rfl | ⟨U, V, hUo, hVo, hdisj, hcov, hei, hej⟩
      · exact absurd rfl h.2
      · exact ⟨U, V, hUo, hVo, hdisj, fun _ _ ↦ ⟨hcov, hei, hej⟩⟩
    · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, disjoint_empty _, fun h1 h2 ↦ absurd ⟨h1, h2⟩ h⟩
  choose Utip Vtip hUtipo hVtipo hUVtipDisj hUVtipProp using htipChoose
  let O : Fin 3 → Set X := fun i ↦ ⋃ (x : X) (_ : x ∈ B i ∧ x ≠ e i), Utip i x
  have hOo : ∀ i, IsOpen (O i) := fun i ↦
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hUtipo i x
  have hUtip_mem_B : ∀ {i : Fin 3} {x : X}, x ∈ B i → x ≠ e i → ∀ z ∈ Utip i x,
      z ∈ B i ∧ ∀ j : Fin 3, j ≠ i → z ∉ B j := by
    intro i x hxB hxne z hzU
    obtain ⟨hcov, hei, hej⟩ := hUVtipProp i x hxB hxne
    have hVconn : IsConnected (Vtip i x ∪ {x}) :=
      (isClosed_and_isConnected_union_singleton (hVtipo i x) (hUtipo i x)
        (hUVtipDisj i x).symm (by rw [union_comm, hcov])).2
    have hzx : z ≠ x := fun h ↦ by
      have : x ∈ Utip i x ∪ Vtip i x := Or.inl (h ▸ hzU)
      rw [hcov] at this; exact this rfl
    have hnotBj : ∀ j : Fin 3, j ≠ i → z ∉ B j := by
      intro j hji hzBj
      rcases hzBj with rfl | ⟨A, C, hAo, hCo, hACdisj, hACcov, hejA, hekC⟩
      · exact Set.disjoint_left.mp (hUVtipDisj i x) hzU (hej j hji)
      · have hsub : Vtip i x ∪ {x} ⊆ A ∪ C := by
          rw [hACcov]
          rintro w (hwV | rfl) hwz
          · exact Set.disjoint_left.mp (hUVtipDisj i x) hzU (hwz ▸ hwV)
          · exact hzx hwz.symm
        have hdisj : (Vtip i x ∪ {x}) ∩ (A ∩ C) = ∅ := by
          ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ hA hC; exact Set.disjoint_left.mp hACdisj hA hC
        obtain ⟨k, hki, hkj⟩ : ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by
          fin_cases i <;> fin_cases j
          all_goals first
            | exact absurd rfl hji
            | exact ⟨0, by decide, by decide⟩
            | exact ⟨1, by decide, by decide⟩
            | exact ⟨2, by decide, by decide⟩
        rcases isPreconnected_iff_subset_of_disjoint_open'.mp hVconn.2 A C hAo hCo hsub hdisj
            with hsubA | hsubC
        · exact Set.disjoint_left.mp hACdisj (hsubA (Or.inl (hej k hki))) (hekC k hkj)
        · exact Set.disjoint_left.mp hACdisj hejA (hsubC (Or.inl (hej j hji)))
    refine ⟨?_, hnotBj⟩
    obtain ⟨j, hj⟩ := hBcov z
    by_cases hji : j = i
    · exact hji ▸ hj
    · exact False.elim (hnotBj j hji hj)
  have hOsubB : ∀ i, O i ⊆ B i := fun i z hz ↦ by
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
    exact (hUtip_mem_B hx.1 hx.2 z hzx).1
  have hOBdisj : ∀ {i j : Fin 3}, i ≠ j → Disjoint (O i) (B j) := fun {i j} hij ↦
    Set.disjoint_left.mpr fun z hzOi hzBj ↦ by
      obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hzOi
      exact (hUtip_mem_B hx.1 hx.2 z hzx).2 j hij.symm hzBj
  have hUtip_chain : ∀ {i : Fin 3} {x y : X},
      x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i →
      x ∈ Utip i y → Utip i x ∪ {x} ⊆ Utip i y := by
    intro i x y hxB hxne hyB hyne hxy
    obtain ⟨hcovx, _, hejx⟩ := hUVtipProp i x hxB hxne
    obtain ⟨hcovy, _, hejy⟩ := hUVtipProp i y hyB hyne
    have hUxConn : IsConnected (Utip i x ∪ {x}) :=
      (isClosed_and_isConnected_union_singleton (hUtipo i x) (hVtipo i x) (hUVtipDisj i x) hcovx).2
    have hVyConn : IsConnected (Vtip i y ∪ {y}) :=
      (isClosed_and_isConnected_union_singleton (hVtipo i y) (hUtipo i y)
        (hUVtipDisj i y).symm (by rw [union_comm, hcovy])).2
    have hxyne : x ≠ y := fun h ↦ by
      have : y ∈ Utip i y ∪ Vtip i y := Or.inl (h ▸ hxy)
      rw [hcovy] at this; exact this rfl
    have hyVx : y ∈ Vtip i x := by
      have hsub : Vtip i y ∪ {y} ⊆ Utip i x ∪ Vtip i x := by
        rw [hcovx]
        rintro w (hwV | rfl) hwx
        · exact Set.disjoint_left.mp (hUVtipDisj i y) hxy (hwx ▸ hwV)
        · exact hxyne hwx.symm
      have hdisj : (Vtip i y ∪ {y}) ∩ (Utip i x ∩ Vtip i x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i x) h1 h2
      obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp hVyConn.2 (Utip i x) (Vtip i x)
          (hUtipo i x) (hVtipo i x) hsub hdisj with hsubU | hsubV
      · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i x) (hsubU (Or.inl (hejy j hji)))
          (hejx j hji))
      · exact hsubV (Or.inr rfl)
    have hsub : Utip i x ∪ {x} ⊆ Utip i y ∪ Vtip i y := by
      rw [hcovy]
      rintro w (hwU | rfl) hwy
      · exact Set.disjoint_left.mp (hUVtipDisj i x) (hwy ▸ hwU) hyVx
      · exact hxyne hwy
    have hdisj : (Utip i x ∪ {x}) ∩ (Utip i y ∩ Vtip i y) = ∅ := by
      ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i y) h1 h2
    rcases isPreconnected_iff_subset_of_disjoint_open'.mp hUxConn.2 (Utip i y) (Vtip i y)
        (hUtipo i y) (hVtipo i y) hsub hdisj with hsubU | hsubV
    · exact hsubU
    · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i y) hxy (hsubV (Or.inr rfl)))
  have hUtip_total : ∀ {i : Fin 3} {x y : X},
      x ∈ B i → x ≠ e i → y ∈ B i → y ≠ e i → x ≠ y →
      x ∈ Utip i y ∨ y ∈ Utip i x := by
    intro i x y hxB hxne hyB hyne hne
    obtain ⟨hcovx, heix, _⟩ := hUVtipProp i x hxB hxne
    obtain ⟨hcovy, heiy, _⟩ := hUVtipProp i y hyB hyne
    rcases (by rw [hcovy]; exact hne : x ∈ Utip i y ∪ Vtip i y) with hxy | hxVy
    · exact Or.inl hxy
    · right
      have hUyConn : IsConnected (Utip i y ∪ {y}) :=
        (isClosed_and_isConnected_union_singleton
          (hUtipo i y) (hVtipo i y) (hUVtipDisj i y) hcovy).2
      have hsub : Utip i y ∪ {y} ⊆ Utip i x ∪ Vtip i x := by
        rw [hcovx]
        rintro w (hwU | rfl) hwx
        · exact Set.disjoint_left.mp (hUVtipDisj i y) (hwx ▸ hwU) hxVy
        · exact hne hwx.symm
      have hdisj : (Utip i y ∪ {y}) ∩ (Utip i x ∩ Vtip i x) = ∅ := by
        ext w; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ h1 h2; exact Set.disjoint_left.mp (hUVtipDisj i x) h1 h2
      rcases isPreconnected_iff_subset_of_disjoint_open'.mp hUyConn.2 (Utip i x) (Vtip i x)
          (hUtipo i x) (hVtipo i x) hsub hdisj with hsubU | hsubV
      · exact hsubU (Or.inr rfl)
      · exact False.elim (Set.disjoint_left.mp (hUVtipDisj i x) heix (hsubV (Or.inl heiy)))
  have hBdiffSub : ∀ i : Fin 3, (B i \ O i).Subsingleton := by
    intro i x hx y hy
    by_contra hne
    by_cases hxe : x = e i
    · subst hxe
      have hyne : y ≠ e i := Ne.symm hne
      exact hx.2 (mem_iUnion₂.mpr ⟨y, ⟨hy.1, hyne⟩, (hUVtipProp i y hy.1 hyne).2.1⟩)
    · by_cases hye : y = e i
      · subst hye
        exact hy.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, hxe⟩, (hUVtipProp i x hx.1 hxe).2.1⟩)
      · rcases hUtip_total hx.1 hxe hy.1 hye hne with hxy | hyx
        · exact hx.2 (mem_iUnion₂.mpr ⟨y, ⟨hy.1, hye⟩, hxy⟩)
        · exact hy.2 (mem_iUnion₂.mpr ⟨x, ⟨hx.1, hxe⟩, hyx⟩)
  have hFfin : ((⋃ i : Fin 3, O i)ᶜ : Set X).Finite := by
    have hsub : (⋃ i : Fin 3, O i)ᶜ ⊆ ⋃ i : Fin 3, B i \ O i := fun x hxF ↦ by
      obtain ⟨i, hi⟩ := hBcov x
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hxF (mem_iUnion.mpr ⟨i, h⟩)⟩
    exact (finite_iUnion fun i ↦ (hBdiffSub i).finite).subset hsub
  exact ⟨⟨B, Utip, Vtip, O, hBcov, fun _ ↦ Or.inl rfl,
    fun hUo hVo hdisj hcov hei hej ↦ Or.inr ⟨_, _, hUo, hVo, hdisj, hcov, hei, hej⟩,
    hUtipo, hVtipo, hUVtipDisj, hUVtipProp, fun _ ↦ rfl, hOo, hOsubB, hOBdisj,
    fun _ _ hij ↦ (hOBdisj hij).mono_right (hOsubB _), hUtip_chain, hUtip_total, hBdiffSub, hFfin⟩⟩

/-- Every closed interval `(Utip i y ∪ {y}) \ Utip i x` along a tip branch is connected. -/
lemma isConnected_tipInterval {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {e : Fin 3 → X} (d : ThreeTipData e) {i : Fin 3} {x y : X}
    (hxB : x ∈ d.B i) (hxne : x ≠ e i) (hyB : y ∈ d.B i) (hyne : y ≠ e i)
    (hxyU : x ∈ d.Utip i y) (hyNotU : y ∉ d.Utip i x) :
    IsConnected ((d.Utip i y ∪ {y}) \ d.Utip i x) := by
  obtain ⟨hcovx, _, _⟩ := d.hUVtipProp i x hxB hxne
  obtain ⟨hcovy, _, _⟩ := d.hUVtipProp i y hyB hyne
  let Ixy : Set X := (d.Utip i y ∪ {y}) \ d.Utip i x
  have hxNotU : x ∉ d.Utip i x := fun h ↦ by
    have : x ∈ d.Utip i x ∪ d.Vtip i x := Or.inl h
    rw [hcovx] at this; exact this rfl
  have hxIxy : x ∈ Ixy := ⟨Or.inl hxyU, hxNotU⟩
  have hyIxy : y ∈ Ixy := ⟨Or.inr rfl, hyNotU⟩
  have hIxyClosed : IsClosed Ixy := by
    have heq : Ixy = (d.Utip i y ∪ {y}) ∩ (d.Vtip i x ∪ {x}) := by
      ext z
      simp only [Ixy, Set.mem_sdiff, mem_inter_iff]
      constructor
      · rintro ⟨hz, hzNot⟩
        refine ⟨hz, ?_⟩
        by_cases hzx : z = x
        · exact Or.inr hzx
        · exact Or.inl ((by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNot)
      · rintro ⟨hz, hzV | rfl⟩
        · exact ⟨hz, fun hzU ↦ Set.disjoint_left.mp (d.hUVtipDisj i x) hzU hzV⟩
        · exact ⟨hz, hxNotU⟩
    rw [heq]
    exact (isClosed_and_isConnected_union_singleton (d.hUtipo i y) (d.hVtipo i y)
      (d.hUVtipDisj i y) hcovy).1.inter
      (isClosed_and_isConnected_union_singleton (d.hVtipo i x) (d.hUtipo i x)
        (d.hUVtipDisj i x).symm (by rw [union_comm, hcovx])).1
  refine ⟨⟨x, hxIxy⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro C D hCc hDc hsub hdisj
  have hcase : ∀ (A₁ A₂ : Set X), IsClosed A₁ → IsClosed A₂ →
      Ixy ⊆ A₁ ∪ A₂ → Ixy ∩ (A₁ ∩ A₂) = ∅ → x ∈ A₁ → Ixy ⊆ A₁ := by
    intro A₁ A₂ hA₁c hA₂c hsubA hdisjA hxA₁
    by_cases hyA₁ : y ∈ A₁
    · have hMclosed : IsClosed (Ixy ∩ A₂) := hIxyClosed.inter hA₂c
      have hMeq : Ixy ∩ A₂ = (d.Utip i y ∩ d.Vtip i x) ∩ A₁ᶜ := by
        ext z
        constructor
        · rintro ⟨⟨hzU | hzy, hzNot⟩, hzA₂⟩
          · have hzNotA₁ : z ∉ A₁ := fun hzA₁ ↦ by
              have : z ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨⟨Or.inl hzU, hzNot⟩, hzA₁, hzA₂⟩
              rw [hdisjA] at this; exact this
            have hzx : z ≠ x := fun h ↦ hzNotA₁ (h ▸ hxA₁)
            have hzVx : z ∈ d.Vtip i x :=
              (by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNot
            exact ⟨⟨hzU, hzVx⟩, hzNotA₁⟩
          · have : y ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hyIxy, hyA₁, hzy ▸ hzA₂⟩
            rw [hdisjA] at this; exact False.elim this
        · rintro ⟨⟨hzUy, hzVx⟩, hzNotA₁⟩
          have hzI : z ∈ Ixy := ⟨Or.inl hzUy, fun hzUx ↦
            Set.disjoint_left.mp (d.hUVtipDisj i x) hzUx hzVx⟩
          exact ⟨hzI, (hsubA hzI).resolve_left hzNotA₁⟩
      have hMopen : IsOpen (Ixy ∩ A₂) := by
        rw [hMeq]; exact ((d.hUtipo i y).inter (d.hVtipo i x)).inter hA₁c.isOpen_compl
      rcases isClopen_iff.mp ⟨hMclosed, hMopen⟩ with hempty | huniv
      · intro z hzI
        rcases hsubA hzI with hz1 | hz2
        · exact hz1
        · have : z ∈ Ixy ∩ A₂ := ⟨hzI, hz2⟩
          rw [hempty] at this; exact False.elim this
      · have : x ∈ Ixy ∩ A₂ := by rw [huniv]; trivial
        have : x ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hxIxy, hxA₁, this.2⟩
        rw [hdisjA] at this; exact False.elim this
    · have hyA₂ : y ∈ A₂ := (hsubA hyIxy).resolve_left hyA₁
      let P₁ : Set X := d.Utip i x ∪ (Ixy ∩ A₁)
      let P₂ : Set X := d.Vtip i y ∪ (Ixy ∩ A₂)
      have hP₁c : IsClosed P₁ := by
        have heq : P₁ = (d.Utip i x ∪ {x}) ∪ (Ixy ∩ A₁) := by
          ext z; simp only [P₁, mem_union, mem_singleton_iff]
          constructor
          · exact fun h ↦ h.elim (fun h ↦ Or.inl (Or.inl h)) Or.inr
          · rintro ((h | rfl) | h)
            · exact Or.inl h
            · exact Or.inr ⟨hxIxy, hxA₁⟩
            · exact Or.inr h
        rw [heq]
        exact (isClosed_and_isConnected_union_singleton (d.hUtipo i x) (d.hVtipo i x)
          (d.hUVtipDisj i x) hcovx).1.union (hIxyClosed.inter hA₁c)
      have hP₂c : IsClosed P₂ := by
        have heq : P₂ = (d.Vtip i y ∪ {y}) ∪ (Ixy ∩ A₂) := by
          ext z; simp only [P₂, mem_union, mem_singleton_iff]
          constructor
          · exact fun h ↦ h.elim (fun h ↦ Or.inl (Or.inl h)) Or.inr
          · rintro ((h | rfl) | h)
            · exact Or.inl h
            · exact Or.inr ⟨hyIxy, hyA₂⟩
            · exact Or.inr h
        rw [heq]
        exact (isClosed_and_isConnected_union_singleton (d.hVtipo i y) (d.hUtipo i y)
          (d.hUVtipDisj i y).symm (by rw [union_comm, hcovy])).1.union (hIxyClosed.inter hA₂c)
      have hPcov : P₁ ∪ P₂ = univ := by
        ext z; simp only [P₁, P₂, mem_union, mem_univ, iff_true]
        by_cases hzUx : z ∈ d.Utip i x
        · exact Or.inl (Or.inl hzUx)
        · by_cases hzVy : z ∈ d.Vtip i y
          · exact Or.inr (Or.inl hzVy)
          · have hzI : z ∈ Ixy := by
              refine ⟨?_, hzUx⟩
              by_cases hzy : z = y
              · exact Or.inr hzy
              · exact Or.inl ((by rw [hcovy]; exact hzy :
                  z ∈ d.Utip i y ∪ d.Vtip i y).resolve_right hzVy)
            rcases hsubA hzI with hz1 | hz2
            · exact Or.inl (Or.inr ⟨hzI, hz1⟩)
            · exact Or.inr (Or.inr ⟨hzI, hz2⟩)
      have hPdisj : Disjoint P₁ P₂ := by
        rw [Set.disjoint_left]
        rintro z (hzUx | ⟨hzI, hzA₁⟩) (hzVy | ⟨hzI', hzA₂⟩)
        · exact Set.disjoint_left.mp (d.hUVtipDisj i y)
            (d.hUtip_chain hxB hxne hyB hyne hxyU (Or.inl hzUx)) hzVy
        · exact hzI'.2 hzUx
        · rcases hzI.1 with hzUy | rfl
          · exact Set.disjoint_left.mp (d.hUVtipDisj i y) hzUy hzVy
          · exact hyA₁ hzA₁
        · have : z ∈ Ixy ∩ (A₁ ∩ A₂) := ⟨hzI, hzA₁, hzA₂⟩
          rw [hdisjA] at this; exact this
      have hP₁clopen : IsClopen P₁ := by
        refine ⟨hP₁c, ?_⟩
        have : P₁ᶜ = P₂ := by
          ext z; constructor
          · intro h; exact (by rw [hPcov]; trivial : z ∈ P₁ ∪ P₂).resolve_left h
          · intro h2 h1; exact Set.disjoint_left.mp hPdisj h1 h2
        rw [← isClosed_compl_iff, this]; exact hP₂c
      rcases isClopen_iff.mp hP₁clopen with hempty | huniv
      · have : x ∈ P₁ := Or.inr ⟨hxIxy, hxA₁⟩
        rw [hempty] at this; exact False.elim this
      · have : y ∈ P₁ := by rw [huniv]; trivial
        exact False.elim (Set.disjoint_left.mp hPdisj this (Or.inr ⟨hyIxy, hyA₂⟩))
  rcases hsub hxIxy with hxC | hxD
  · exact Or.inl (hcase C D hCc hDc hsub hdisj hxC)
  · exact Or.inr (hcase D C hDc hCc (by rwa [union_comm])
      (by rw [inter_comm D C]; exact hdisj) hxD)

/-- In the no-top-element case (`B i \ {e i} ⊆ O i`), every tail `closure (O i) \ Utip i x` is
connected. -/
lemma isConnected_closure_sdiff_Utip {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {e : Fin 3 → X} (d : ThreeTipData e) {i : Fin 3}
    (hAllInO : ∀ x ∈ d.B i, x ≠ e i → x ∈ d.O i)
    {x : X} (hxB : x ∈ d.B i) (hxne : x ≠ e i) :
    IsConnected (closure (d.O i) \ d.Utip i x) := by
  obtain ⟨hcovx, heix, _⟩ := d.hUVtipProp i x hxB hxne
  let Sx : Set X := d.O i \ d.Utip i x
  have hxSx : x ∈ Sx := ⟨hAllInO x hxB hxne, fun h ↦ by
    have : x ∈ d.Utip i x ∪ d.Vtip i x := Or.inl h
    rw [hcovx] at this; exact this rfl⟩
  have hSxConn : IsConnected Sx := by
    refine ⟨⟨x, hxSx⟩, ?_⟩
    have hpiece : ∀ y ∈ Sx, IsConnected ((d.Utip i y ∪ {y}) \ d.Utip i x) ∧
        x ∈ (d.Utip i y ∪ {y}) \ d.Utip i x ∧ y ∈ (d.Utip i y ∪ {y}) \ d.Utip i x ∧
        (d.Utip i y ∪ {y}) \ d.Utip i x ⊆ Sx := by
      intro y ⟨hyO, hyNotU⟩
      have hyB : y ∈ d.B i := d.hOsubB i hyO
      by_cases hyx : y = x
      · subst hyx
        have heq : (d.Utip i y ∪ {y}) \ d.Utip i y = {y} := by
          ext z
          simp only [Set.mem_sdiff, mem_union, mem_singleton_iff]
          exact ⟨fun ⟨h1, h2⟩ ↦ h1.resolve_left h2, fun h ↦ ⟨Or.inr h, h ▸ hyNotU⟩⟩
        rw [heq]
        exact ⟨isConnected_singleton, rfl, rfl, singleton_subset_iff.mpr hxSx⟩
      · have hyne : y ≠ e i := fun h ↦ hyNotU (h ▸ heix)
        have hxyU : x ∈ d.Utip i y := by
          rcases d.hUtip_total hxB hxne hyB hyne (Ne.symm hyx) with h | h
          · exact h
          · exact False.elim (hyNotU h)
        refine ⟨isConnected_tipInterval d hxB hxne hyB hyne hxyU hyNotU,
          ⟨Or.inl hxyU, hxSx.2⟩, ⟨Or.inr rfl, hyNotU⟩, ?_⟩
        rintro z ⟨hzU | rfl, hzNot⟩
        · exact ⟨by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨y, ⟨hyB, hyne⟩, hzU⟩, hzNot⟩
        · exact ⟨hyO, hzNot⟩
    have hUnion : Sx = ⋃₀ ((fun y ↦ (d.Utip i y ∪ {y}) \ d.Utip i x) '' Sx) := by
      rw [sUnion_image]
      ext z
      exact ⟨fun hz ↦ mem_iUnion₂.mpr ⟨z, hz, (hpiece z hz).2.2.1⟩,
        fun hz ↦ by obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz; exact (hpiece y hy).2.2.2 hzy⟩
    rw [hUnion]
    exact isPreconnected_sUnion x _
      (by rintro _ ⟨y, hy, rfl⟩; exact (hpiece y hy).2.1)
      (by rintro _ ⟨y, hy, rfl⟩; exact (hpiece y hy).1.2)
  have hTeq : closure Sx = closure (d.O i) \ d.Utip i x := by
    apply Subset.antisymm
    · refine subset_sdiff.mpr ⟨closure_mono sdiff_subset, ?_⟩
      rw [Set.disjoint_left]
      intro z hzcl hzU
      obtain ⟨w, hwU, hwSx⟩ := mem_closure_iff.mp hzcl (d.Utip i x) (d.hUtipo i x) hzU
      exact hwSx.2 hwU
    · rintro z ⟨hzcl, hzNotU⟩
      by_cases hzx : z = x
      · exact subset_closure (hzx ▸ hxSx)
      · have hzVx : z ∈ d.Vtip i x :=
          (by rw [hcovx]; exact hzx : z ∈ d.Utip i x ∪ d.Vtip i x).resolve_left hzNotU
        rw [mem_closure_iff]
        intro G hGo hzG
        obtain ⟨w, hwG, hwO⟩ :=
          mem_closure_iff.mp hzcl (G ∩ d.Vtip i x) (hGo.inter (d.hVtipo i x)) ⟨hzG, hzVx⟩
        exact ⟨w, hwG.1, hwO, fun hwU ↦ Set.disjoint_left.mp (d.hUVtipDisj i x) hwU hwG.2⟩
  rw [← hTeq]
  exact hSxConn.closure

/-- Whenever `d.O i` is nonempty, its frontier `closure (d.O i) \ d.O i` is a singleton `{w}` with
`w ∈ d.B i \ d.O i` and `w ≠ e j` for all `j`. -/
lemma threeTipData_frontier_single {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {e : Fin 3 → X} (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (d : ThreeTipData e) {i : Fin 3} (hOne : (d.O i).Nonempty) :
    ∃ w : X, closure (d.O i) \ d.O i = {w} ∧ w ∈ d.B i \ d.O i ∧ ∀ j : Fin 3, w ≠ e j := by
  have _ : Nontrivial X := ⟨⟨e 0, e 1, heInj.ne (by decide)⟩⟩
  let F : Set X := (⋃ j : Fin 3, d.O j)ᶜ
  have hFrSubF : closure (d.O i) \ d.O i ⊆ F := by
    intro z ⟨hzcl, hznot⟩ hmem
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hmem
    by_cases hji : j = i
    · exact hznot (hji ▸ hzj)
    · obtain ⟨u, huOj, huOi⟩ := mem_closure_iff.mp hzcl (d.O j) (d.hOo j) hzj
      exact Set.disjoint_left.mp (d.hOOdisj (Ne.symm hji)) huOi huOj
  have hFrNe : (closure (d.O i) \ d.O i).Nonempty := by
    by_contra hempty
    have heqE : closure (d.O i) \ d.O i = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
    have hOcl : IsClosed (d.O i) := by
      rw [← closure_subset_iff_isClosed]
      intro z hz
      by_contra hznot
      have : z ∈ closure (d.O i) \ d.O i := ⟨hz, hznot⟩
      rw [heqE] at this; exact this
    rcases isClopen_iff.mp ⟨hOcl, d.hOo i⟩ with hOe | hOu
    · obtain ⟨u, hu⟩ := hOne; rw [hOe] at hu; exact hu
    · obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      have hejO : e j ∈ d.O i := by rw [hOu]; trivial
      exact Set.disjoint_left.mp (d.hOBdisj hji.symm) hejO (d.heiB j)
  have hFrSub : (closure (d.O i) \ d.O i).Subsingleton := by
    by_cases hhasTop : ∃ v ∈ d.B i \ d.O i, v ≠ e i
    · obtain ⟨v, ⟨hvB, hvNotO⟩, hvne⟩ := hhasTop
      have hOeq : d.O i = d.Utip i v := by
        rw [d.hOeq i]; ext z
        constructor
        · intro hz
          obtain ⟨x, ⟨hxB, hxne⟩, hzx⟩ := mem_iUnion₂.mp hz
          by_cases hxv : x = v
          · exact hxv ▸ hzx
          · rcases d.hUtip_total hxB hxne hvB hvne hxv with hxvU | hvxU
            · exact d.hUtip_chain hxB hxne hvB hvne hxvU (Or.inl hzx)
            · exact False.elim (hvNotO
                (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, hvxU⟩))
        · intro hz; exact mem_iUnion₂.mpr ⟨v, ⟨hvB, hvne⟩, hz⟩
      obtain ⟨hcovv, _, _⟩ := d.hUVtipProp i v hvB hvne
      have hclSub : closure (d.O i) ⊆ d.Utip i v ∪ {v} := by
        rw [hOeq]
        exact closure_minimal subset_union_left
          (isClosed_and_isConnected_union_singleton (d.hUtipo i v) (d.hVtipo i v)
            (d.hUVtipDisj i v) hcovv).1
      intro w₁ hw₁ w₂ hw₂
      exact ((hclSub hw₁.1).resolve_left (hOeq ▸ hw₁.2)).trans
        ((hclSub hw₂.1).resolve_left (hOeq ▸ hw₂.2)).symm
    · push Not at hhasTop
      have hAllInO : ∀ x ∈ d.B i, x ≠ e i → x ∈ d.O i := fun x hxB hxne ↦ by
        by_contra hxNot; exact hxne (hhasTop x ⟨hxB, hxNot⟩)
      intro w₁ hw₁ w₂ hw₂
      by_contra hne
      have hFrFin : (closure (d.O i) \ d.O i).Finite := d.hFfin.subset hFrSubF
      let R₂ : Set X := (closure (d.O i) \ d.O i) \ {w₁}
      obtain ⟨G₁, G₂, hG₁o, hG₂o, hw₁G₁, hR₂G₂, hGdisj⟩ :=
        normal_separation isClosed_singleton (hFrFin.sdiff).isClosed
          (Set.disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1)
      let T : {x : X // x ∈ d.B i ∧ x ≠ e i} → Set X := fun x ↦ closure (d.O i) \ d.Utip i x.val
      have hTclosed : ∀ x, IsClosed (T x) := fun x ↦ isClosed_closure.sdiff (d.hUtipo i x.val)
      have : Nonempty {x : X // x ∈ d.B i ∧ x ≠ e i} := by
        obtain ⟨u, hu⟩ := hOne
        rw [d.hOeq i] at hu
        obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp hu
        exact ⟨⟨x, hx⟩⟩
      have hTdir : Directed (· ⊇ ·) (fun x ↦ T x ∩ (G₁ ∪ G₂)ᶜ) := by
        intro a b
        by_cases hab : a.val = b.val
        · exact ⟨b, by simp only [ne_eq, hab, compl_sup, ge_iff_le, Std.le_refl, T], subset_rfl⟩
        · rcases d.hUtip_total a.property.1 a.property.2 b.property.1 b.property.2 hab
              with hlt | hgt
          · exact ⟨b, inter_subset_inter_left _ (sdiff_subset_sdiff_right
              (subset_union_left.trans
                (d.hUtip_chain a.property.1 a.property.2 b.property.1 b.property.2 hlt))),
              subset_rfl⟩
          · exact ⟨a, subset_rfl, inter_subset_inter_left _ (sdiff_subset_sdiff_right
              (subset_union_left.trans
                (d.hUtip_chain b.property.1 b.property.2 a.property.1 a.property.2 hgt)))⟩
      have hTne : ∀ x₀, (T x₀ ∩ (G₁ ∪ G₂)ᶜ).Nonempty := fun x₀ ↦ by
        by_contra hempty
        have heqE : T x₀ ∩ (G₁ ∪ G₂)ᶜ = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hempty ⟨z, hz⟩
        have hsubG : T x₀ ⊆ G₁ ∪ G₂ := fun z hz ↦ by
          by_contra hzG; have : z ∈ T x₀ ∩ (G₁ ∪ G₂)ᶜ := ⟨hz, hzG⟩; rw [heqE] at this; exact this
        have hdisjT : T x₀ ∩ (G₁ ∩ G₂) = ∅ := by
          ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ h1 h2; exact Set.disjoint_left.mp hGdisj h1 h2
        have hw₁T : w₁ ∈ T x₀ := ⟨hw₁.1, fun h ↦ hw₁.2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x₀.val, x₀.property, h⟩)⟩
        have hw₂T : w₂ ∈ T x₀ := ⟨hw₂.1, fun h ↦ hw₂.2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x₀.val, x₀.property, h⟩)⟩
        rcases isPreconnected_iff_subset_of_disjoint_open'.mp
            (isConnected_closure_sdiff_Utip d hAllInO x₀.property.1 x₀.property.2).2
            G₁ G₂ hG₁o hG₂o hsubG hdisjT with hsub1 | hsub2
        · exact Set.disjoint_left.mp hGdisj (hsub1 hw₂T) (hR₂G₂ ⟨hw₂, Ne.symm hne⟩)
        · exact Set.disjoint_left.mp hGdisj (hw₁G₁ rfl) (hsub2 hw₁T)
      obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun x ↦ T x ∩ (G₁ ∪ G₂)ᶜ) hTdir hTne
        (fun x ↦ ((hTclosed x).inter (hG₁o.union hG₂o).isClosed_compl).isCompact)
        (fun x ↦ (hTclosed x).inter (hG₁o.union hG₂o).isClosed_compl)
      obtain ⟨x₀⟩ := ‹Nonempty {x : X // x ∈ d.B i ∧ x ≠ e i}›
      have hzFr : z ∈ closure (d.O i) \ d.O i := by
        refine ⟨(mem_iInter.mp hz x₀).1.1, fun hzO ↦ ?_⟩
        rw [d.hOeq i] at hzO
        obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hzO
        exact (mem_iInter.mp hz ⟨x, hx⟩).1.2 hzx
      by_cases hzw : z = w₁
      · exact (mem_iInter.mp hz x₀).2 (Or.inl (hzw ▸ hw₁G₁ rfl))
      · exact (mem_iInter.mp hz x₀).2 (Or.inr (hR₂G₂ ⟨hzFr, hzw⟩))
  obtain ⟨w, hw⟩ := hFrNe
  have hFrEq : closure (d.O i) \ d.O i = {w} := by
    ext z; exact ⟨fun hz ↦ hFrSub hz hw, fun hz ↦ hz ▸ hw⟩
  have hcovW : d.O i ∪ (closure (d.O i))ᶜ = ({w}ᶜ : Set X) := by
    ext z; simp only [mem_union, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro (hzO | hznot) rfl
      · exact hw.2 hzO
      · exact hznot hw.1
    · intro hzne
      by_cases hzcl : z ∈ closure (d.O i)
      · by_contra hnot
        have : z ∈ closure (d.O i) \ d.O i := ⟨hzcl, fun h ↦ hnot (Or.inl h)⟩
        rw [hFrEq] at this; exact hzne this
      · exact Or.inr hzcl
  have hdisjW : Disjoint (d.O i) (closure (d.O i))ᶜ :=
    Set.disjoint_left.mpr fun _ h1 h2 ↦ h2 (subset_closure h1)
  have hwNotEj : ∀ j : Fin 3, w ≠ e j := by
    intro j hwe
    obtain ⟨k, hki, hkj⟩ : ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by
      fin_cases i <;> fin_cases j
      all_goals first
        | exact ⟨0, by decide, by decide⟩
        | exact ⟨1, by decide, by decide⟩
        | exact ⟨2, by decide, by decide⟩
    have hekNotCl : e k ∈ (closure (d.O i))ᶜ := fun hcl ↦ by
      have hnotO : e k ∉ d.O i := fun h ↦ Set.disjoint_left.mp (d.hOBdisj hki.symm) h (d.heiB k)
      have : e k ∈ closure (d.O i) \ d.O i := ⟨hcl, hnotO⟩
      rw [hFrEq, hwe] at this; exact hkj (heInj this)
    exact (not_isConnected_compl_singleton_iff (e j)).mpr
      ⟨d.O i, (closure (d.O i))ᶜ, d.hOo i, isClosed_closure.isOpen_compl, hOne,
        ⟨e k, hekNotCl⟩, hdisjW, hwe ▸ hcovW⟩ (heNC j)
  have hwBi : w ∈ d.B i := d.hB_of_sep (d.hOo i) isClosed_closure.isOpen_compl hdisjW hcovW
    (by
      obtain ⟨u, hu⟩ := hOne
      rw [d.hOeq i] at hu ⊢
      obtain ⟨x, ⟨hxB, hxne⟩, _⟩ := mem_iUnion₂.mp hu
      exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, (d.hUVtipProp i x hxB hxne).2.1⟩)
    (fun j hji hcl ↦ by
      have hnotO : e j ∉ d.O i := fun h ↦ Set.disjoint_left.mp (d.hOBdisj hji.symm) h (d.heiB j)
      have : e j ∈ closure (d.O i) \ d.O i := ⟨hcl, hnotO⟩
      rw [hFrEq] at this; exact hwNotEj j this.symm)
  exact ⟨w, hFrEq, ⟨hwBi, hw.2⟩, hwNotEj⟩

/-- All three open branch interiors `d.O 0, d.O 1, d.O 2` are nonempty and share a unique common
frontier point `v` with `d.B i = closure (d.O i) = d.O i ∪ {v}`. -/
lemma threeTipData_common_center {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [T2Space X]
    {e : Fin 3 → X} (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (d : ThreeTipData e) :
    ∃ v : X, (∀ i : Fin 3, closure (d.O i) = d.O i ∪ {v}) ∧
      (∀ i : Fin 3, d.B i = closure (d.O i)) ∧
      (∀ i : Fin 3, v ∈ d.B i \ d.O i) ∧ (∀ j : Fin 3, v ≠ e j) := by
  have hOne : ∀ i : Fin 3, (d.O i).Nonempty := by
    intro i
    by_contra hOe
    have hOempty : d.O i = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hOe ⟨z, hz⟩
    have hnotCl : ∀ j : Fin 3, e i ∉ closure (d.O j) := by
      intro j hjcl
      by_cases hje : (d.O j).Nonempty
      · obtain ⟨w, hwFr, _, hwNotE⟩ := threeTipData_frontier_single heInj heNC d hje
        by_cases heiOj : e i ∈ d.O j
        · by_cases hji : j = i
          · rw [hji, hOempty] at heiOj; exact heiOj
          · exact Set.disjoint_left.mp (d.hOBdisj hji) heiOj (d.heiB i)
        · have : e i ∈ closure (d.O j) \ d.O j := ⟨hjcl, heiOj⟩
          rw [hwFr] at this; exact hwNotE i this.symm
      · have hjeE : d.O j = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ hje ⟨z, hz⟩
        rw [hjeE, closure_empty] at hjcl; exact hjcl
    let F : Set X := (⋃ j : Fin 3, d.O j)ᶜ
    let Uopen : Set X := (⋃ j : Fin 3, closure (d.O j))ᶜ ∩ (F \ {e i})ᶜ
    have hUo : IsOpen Uopen :=
      (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure).isOpen_compl.inter
        (d.hFfin.sdiff).isClosed.isOpen_compl
    have heiU : e i ∈ Uopen := ⟨fun hmem ↦ by
      obtain ⟨j, hj⟩ := mem_iUnion.mp hmem; exact hnotCl j hj, fun h ↦ h.2 rfl⟩
    have hUeq : Uopen = {e i} := by
      ext z; refine ⟨fun hz ↦ ?_, fun h ↦ h ▸ heiU⟩
      by_contra hzne
      have hzF : z ∈ F := fun hmem ↦ by
        obtain ⟨j, hzj⟩ := mem_iUnion.mp hmem
        exact hz.1 (mem_iUnion.mpr ⟨j, subset_closure hzj⟩)
      exact hz.2 ⟨hzF, hzne⟩
    rcases isClopen_iff.mp ⟨isClosed_singleton, hUeq ▸ hUo⟩ with hempty | huniv
    · have : e i ∈ (∅ : Set X) := hempty ▸ rfl; exact this
    · obtain ⟨j, hji⟩ : ∃ j : Fin 3, j ≠ i :=
        if h : (0 : Fin 3) = i then ⟨1, by omega⟩ else ⟨0, h⟩
      have : e j ∈ ({e i} : Set X) := by rw [huniv]; trivial
      exact hji (heInj this)
  choose w hwFr hwBi hwNotE using fun i : Fin 3 ↦
    threeTipData_frontier_single heInj heNC d (hOne i)
  have hclEq : ∀ i : Fin 3, closure (d.O i) = d.O i ∪ {w i} := fun i ↦ by
    ext z
    constructor
    · intro hz
      by_cases hzO : z ∈ d.O i
      · exact Or.inl hzO
      · have : z ∈ closure (d.O i) \ d.O i := ⟨hz, hzO⟩
        rw [hwFr i] at this; exact Or.inr this
    · rintro (hzO | rfl)
      · exact subset_closure hzO
      · have : w i ∈ closure (d.O i) \ d.O i := by rw [hwFr i]; rfl
        exact this.1
  have hBeqCl : ∀ i : Fin 3, d.B i = closure (d.O i) := fun i ↦ by
    rw [hclEq i]; ext z
    constructor
    · intro hzB
      by_cases hzO : z ∈ d.O i
      · exact Or.inl hzO
      · exact Or.inr (d.hBdiffSub i ⟨hzB, hzO⟩ (hwBi i))
    · rintro (hzO | rfl)
      · exact d.hOsubB i hzO
      · exact (hwBi i).1
  have hclDisjOfNe : ∀ {i j : Fin 3}, i ≠ j → w i ≠ w j →
      Disjoint (closure (d.O i)) (closure (d.O j)) := by
    intro i j hij hne
    rw [hclEq i, hclEq j, Set.disjoint_left]
    rintro z (hzO | rfl) (hzO' | hzw)
    · exact Set.disjoint_left.mp (d.hOOdisj hij) hzO hzO'
    · exact Set.disjoint_left.mp (d.hOBdisj hij) hzO (hzw ▸ (hwBi j).1)
    · exact Set.disjoint_left.mp (d.hOBdisj hij.symm) hzO' (hwBi i).1
    · exact hne hzw
  have hstepEq : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k → w i = w j ∨ w i = w k := by
    intro i j k hij hik hjk
    by_contra hnot
    rcases not_or.mp hnot with ⟨hne1, hne2⟩
    have hdisj : Disjoint (closure (d.O i)) (closure (d.O j) ∪ closure (d.O k)) :=
      disjoint_union_right.mpr ⟨hclDisjOfNe hij hne1, hclDisjOfNe hik hne2⟩
    have hcov3 : closure (d.O i) ∪ (closure (d.O j) ∪ closure (d.O k)) = univ := by
      ext z; simp only [mem_union, mem_univ, iff_true]
      obtain ⟨r, hr⟩ := d.hBcov z
      rw [hBeqCl r] at hr
      have h1 : i.val ≠ j.val := Fin.val_ne_of_ne hij
      have h2 : i.val ≠ k.val := Fin.val_ne_of_ne hik
      have h3 : j.val ≠ k.val := Fin.val_ne_of_ne hjk
      have hv : r.val = i.val ∨ r.val = j.val ∨ r.val = k.val := by omega
      rcases hv with h | h | h
      · exact Or.inl (Fin.ext h ▸ hr)
      · exact Or.inr (Or.inl (Fin.ext h ▸ hr))
      · exact Or.inr (Or.inr (Fin.ext h ▸ hr))
    have hclopen : IsClopen (closure (d.O i)) := by
      refine ⟨isClosed_closure, ?_⟩
      have : (closure (d.O i))ᶜ = closure (d.O j) ∪ closure (d.O k) := by
        ext z; constructor
        · intro h; exact (by rw [hcov3]; trivial : z ∈ closure (d.O i) ∪ _).resolve_left h
        · intro h2 h1; exact Set.disjoint_left.mp hdisj h1 h2
      rw [← isClosed_compl_iff, this]; exact isClosed_closure.union isClosed_closure
    rcases isClopen_iff.mp hclopen with hempty | huniv
    · obtain ⟨u, hu⟩ := hOne i; have : u ∈ (∅ : Set X) := hempty ▸ subset_closure hu; exact this
    · obtain ⟨u, hu⟩ := hOne j; have : u ∈ closure (d.O i) := by rw [huniv]; trivial
      exact Set.disjoint_left.mp hdisj this (Or.inl (subset_closure hu))
  have h0 := hstepEq 0 1 2 (by decide) (by decide) (by decide)
  have h1 := hstepEq 1 0 2 (by decide) (by decide) (by decide)
  have h2 := hstepEq 2 0 1 (by decide) (by decide) (by decide)
  have h01 : w 0 = w 1 := h0.elim id fun h ↦ h1.elim Eq.symm (fun h' ↦ h.trans h'.symm)
  have h02 : w 0 = w 2 := h0.elim (fun h ↦ h2.elim Eq.symm (fun h'' ↦ h.trans h''.symm)) id
  have hwEq : ∀ i : Fin 3, w i = w 0 := fun i ↦
    match i with | 0 => rfl | 1 => h01.symm | 2 => h02.symm
  exact ⟨w 0, fun i ↦ hwEq i ▸ hclEq i, hBeqCl, fun i ↦ hwEq i ▸ hwBi i, hwNotE 0⟩

/-- If `X` is a compact connected metrizable space with exactly 3 non-cut points `e 0, e 1, e 2`,
then `X` embeds into `SimpleTriod`. -/
lemma embeds_into_triod_of_three_nonCutPoints {X : Type} [TopologicalSpace X]
    [CompactSpace X] [ConnectedSpace X] [TopologicalSpace.MetrizableSpace X]
    (e : Fin 3 → X) (heInj : Injective e)
    (heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X))
    (honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i) :
    ∃ emb : X → ↥SimpleTriod, Topology.IsEmbedding emb := by
  have _ : T2Space X := inferInstance
  obtain ⟨d⟩ := exists_threeTipData e heInj heNC honly
  obtain ⟨v, hclEq, hBeqCl, hvBi, hvNotE⟩ := threeTipData_common_center heInj heNC d
  have hKarc : ∀ i : Fin 3, ∃ φ : ↥(closure (d.O i)) ≃ₜ unitInterval,
      φ ⟨v, by rw [hclEq i]; exact Or.inr rfl⟩ = 0 := by
    intro i
    have hvMem : v ∈ closure (d.O i) := by rw [hclEq i]; exact Or.inr rfl
    have heiMem : e i ∈ closure (d.O i) := by rw [← hBeqCl i]; exact d.heiB i
    have hvei : v ≠ e i := hvNotE i
    have _ : CompactSpace ↥(closure (d.O i)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have _ : ConnectedSpace ↥(closure (d.O i)) := by
      rw [← isConnected_iff_connectedSpace]
      have hOeqV : d.O i = d.Utip i v := by
        rw [d.hOeq i]; ext z
        constructor
        · intro hz
          obtain ⟨x, ⟨hxB, hxne⟩, hzx⟩ := mem_iUnion₂.mp hz
          by_cases hxv : x = v
          · exact hxv ▸ hzx
          · rcases d.hUtip_total hxB hxne (hvBi i).1 hvei hxv with hxvU | hvxU
            · exact d.hUtip_chain hxB hxne (hvBi i).1 hvei hxvU (Or.inl hzx)
            · exact False.elim ((hvBi i).2
                (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x, ⟨hxB, hxne⟩, hvxU⟩))
        · intro hz; exact mem_iUnion₂.mpr ⟨v, ⟨(hvBi i).1, hvei⟩, hz⟩
      rw [hclEq i, hOeqV]
      exact (isClosed_and_isConnected_union_singleton (d.hUtipo i v) (d.hVtipo i v)
        (d.hUVtipDisj i v) (d.hUVtipProp i v (hvBi i).1 hvei).1).2
    have hKsep : ∀ x : ↥(closure (d.O i)), x ≠ ⟨v, hvMem⟩ → x ≠ ⟨e i, heiMem⟩ →
        ∃ U V : Set ↥(closure (d.O i)), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧
          ⟨v, hvMem⟩ ∈ U ∧ ⟨e i, heiMem⟩ ∈ V := by
      intro x hxv hxe
      have hxB : x.val ∈ d.B i := by rw [hBeqCl i]; exact x.property
      have hxne : x.val ≠ e i := fun h ↦ hxe (Subtype.ext h)
      have hxnv : x.val ≠ v := fun h ↦ hxv (Subtype.ext h)
      obtain ⟨hcovx, heix, _⟩ := d.hUVtipProp i x.val hxB hxne
      have hvVx : v ∈ d.Vtip i x.val := by
        have hvIn : v ∈ d.Utip i x.val ∪ d.Vtip i x.val := by rw [hcovx]; exact hxnv.symm
        exact hvIn.resolve_left fun hvUx ↦ (hvBi i).2
          (by rw [d.hOeq i]; exact mem_iUnion₂.mpr ⟨x.val, ⟨hxB, hxne⟩, hvUx⟩)
      refine ⟨Subtype.val ⁻¹' d.Vtip i x.val, Subtype.val ⁻¹' d.Utip i x.val,
        (d.hVtipo i x.val).preimage continuous_subtypeVal,
        (d.hUtipo i x.val).preimage continuous_subtypeVal,
        (d.hUVtipDisj i x.val).symm.preimage Subtype.val, ?_, hvVx, heix⟩
      ext z; simp only [mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff]
      have hz := congrArg (fun S : Set X ↦ z.val ∈ S) hcovx
      simp only [mem_union, mem_compl_iff, mem_singleton_iff] at hz
      rw [or_comm, hz]
      exact ⟨fun h h' ↦ h (congrArg Subtype.val h'), fun h h' ↦ h (Subtype.ext h')⟩
    obtain ⟨φ, hφ0, _⟩ := exists_homeomorph_unitInterval_of_two_endpoints
      (a := ⟨v, hvMem⟩) (b := ⟨e i, heiMem⟩) (fun h ↦ hvei (congrArg Subtype.val h)) hKsep
    exact ⟨φ, hφ0⟩
  choose φ hφ0 using hKarc
  classical
  let emb : X → ↥SimpleTriod := fun x ↦
    if h0 : x ∈ closure (d.O 0) then triodBranchMap 0 (φ 0 ⟨x, h0⟩)
    else if h1 : x ∈ closure (d.O 1) then triodBranchMap 1 (φ 1 ⟨x, h1⟩)
    else triodBranchMap 2 (φ 2 ⟨x, by
      obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
      fin_cases i
      · exact absurd hi h0
      · exact absurd hi h1
      · exact hi⟩)
  have hemb_eq : ∀ (i : Fin 3) (x : X) (hx : x ∈ closure (d.O i)),
      emb x = triodBranchMap i (φ i ⟨x, hx⟩) := by
    intro i x hx
    have hclInter : ∀ {a b : Fin 3}, a ≠ b →
        x ∈ closure (d.O a) → x ∈ closure (d.O b) → x = v := by
      intro a b hab ha hb
      rw [hclEq a] at ha; rw [hclEq b] at hb
      rcases ha with haO | rfl
      · rcases hb with hbO | rfl
        · exact False.elim (Set.disjoint_left.mp (d.hOOdisj hab) haO hbO)
        · exact False.elim ((hvBi a).2 haO)
      · rfl
    match i, hx with
    | 0, hx => simp only [emb, hx, ↓reduceDIte]
    | 1, hx =>
      by_cases h0 : x ∈ closure (d.O 0)
      · have hxv : x = v := hclInter (by decide) h0 hx
        subst hxv; simp only [emb, h0, ↓reduceDIte, hφ0 0, hφ0 1, triodBranchMap_zero]
      · simp only [emb, h0, hx, ↓reduceDIte]
    | 2, hx =>
      by_cases h0 : x ∈ closure (d.O 0)
      · have hxv : x = v := hclInter (by decide) h0 hx
        subst hxv; simp only [emb, h0, ↓reduceDIte, hφ0 0, hφ0 2, triodBranchMap_zero]
      · by_cases h1 : x ∈ closure (d.O 1)
        · have hxv : x = v := hclInter (by decide) h1 hx
          subst hxv; simp only [emb, h0, h1, ↓reduceDIte, hφ0 1, hφ0 2, triodBranchMap_zero]
        · simp only [emb, h0, h1, ↓reduceDIte]
  have hembCont : Continuous emb := by
    rw [continuous_iff_isClosed]; intro S hSc
    have hdecomp : emb ⁻¹' S = ⋃ i : Fin 3, (Subtype.val '' ((fun y : ↥(closure (d.O i)) ↦
        triodBranchMap i (φ i y)) ⁻¹' S)) := by
      ext x; simp only [mem_preimage, mem_iUnion, mem_image]
      constructor
      · intro hxS
        obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
        refine ⟨i, ⟨x, hi⟩, ?_, rfl⟩; rw [← hemb_eq i x hi]; exact hxS
      · rintro ⟨i, ⟨y, hy⟩, hyS, rfl⟩; rw [hemb_eq i y hy]; exact hyS
    rw [hdecomp]
    refine isClosed_iUnion_of_finite fun i ↦ ?_
    exact isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _
      (hSc.preimage ((continuous_triodBranchMap i).comp (φ i).continuous))
  have hembInj : Injective emb := by
    intro x y hxy
    obtain ⟨i, hi⟩ := d.hBcov x; rw [hBeqCl i] at hi
    obtain ⟨j, hj⟩ := d.hBcov y; rw [hBeqCl j] at hj
    rw [hemb_eq i x hi, hemb_eq j y hj] at hxy
    rcases triodBranchMap_inj hxy with ⟨rfl, hφeq⟩ | ⟨h0x, h0y⟩
    · exact congrArg Subtype.val ((φ i).injective hφeq)
    · exact (congrArg Subtype.val ((φ i).injective (h0x.trans (hφ0 i).symm))).trans
        (congrArg Subtype.val ((φ j).injective (h0y.trans (hφ0 j).symm))).symm
  exact ⟨emb, (hembCont.isClosedEmbedding hembInj).isEmbedding⟩

/-- **TBE-OP-4487** is true: every compact connected metrizable space that is 4-point cleavable
over `SimpleTriod` embeds into `SimpleTriod`. -/
theorem proved : QagtPartQ1.ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds := by
  intro X _ _ _ _ hcleave
  by_cases hnt : Nontrivial X
  · obtain ⟨e₀, e₁, h01, hnc0, hnc1⟩ := exists_two_nonCutPoints (X := X)
    by_cases hthird : ∃ e₂ : X, e₂ ≠ e₀ ∧ e₂ ≠ e₁ ∧ IsConnected ({e₂}ᶜ : Set X)
    · obtain ⟨e₂, h20, h21, hnc2⟩ := hthird
      let e : Fin 3 → X := ![e₀, e₁, e₂]
      have heInj : Injective e := fun i j hij ↦
        match i, j, hij with
        | 0, 0, _ => rfl
        | 0, 1, h => absurd h h01
        | 0, 2, h => absurd h h20.symm
        | 1, 0, h => absurd h h01.symm
        | 1, 1, _ => rfl
        | 1, 2, h => absurd h h21.symm
        | 2, 0, h => absurd h h20
        | 2, 1, h => absurd h h21
        | 2, 2, _ => rfl
      have heNC : ∀ i : Fin 3, IsConnected ({e i}ᶜ : Set X) := by
        intro i; fin_cases i
        · exact hnc0
        · exact hnc1
        · exact hnc2
      have honly : ∀ x : X, IsConnected ({x}ᶜ : Set X) → ∃ i : Fin 3, x = e i := by
        intro x hxNC
        by_contra hno
        push Not at hno
        let x4 : Fin 4 → X := ![e₀, e₁, e₂, x]
        have hx4Inj : Injective x4 := fun i j hij ↦
          match i, j, hij with
          | 0, 0, _ => rfl
          | 0, 1, h => absurd h h01
          | 0, 2, h => absurd h h20.symm
          | 0, 3, h => absurd h.symm (hno 0)
          | 1, 0, h => absurd h h01.symm
          | 1, 1, _ => rfl
          | 1, 2, h => absurd h h21.symm
          | 1, 3, h => absurd h.symm (hno 1)
          | 2, 0, h => absurd h h20
          | 2, 1, h => absurd h h21
          | 2, 2, _ => rfl
          | 2, 3, h => absurd h.symm (hno 2)
          | 3, 0, h => absurd h (hno 0)
          | 3, 1, h => absurd h (hno 1)
          | 3, 2, h => absurd h (hno 2)
          | 3, 3, _ => rfl
        have hx4NC : ∀ i : Fin 4, IsConnected ({x4 i}ᶜ : Set X) := by
          intro i; fin_cases i
          · exact hnc0
          · exact hnc1
          · exact hnc2
          · exact hxNC
        exact not_four_nonCutPoints hcleave x4 hx4Inj hx4NC
      exact embeds_into_triod_of_three_nonCutPoints e heInj heNC honly
    · push Not at hthird
      have honly2 : ∀ x : X, IsConnected ({x}ᶜ : Set X) → x = e₀ ∨ x = e₁ := by
        intro x hxNC
        by_contra hnot
        rcases not_or.mp hnot with ⟨h0, h1⟩
        exact hthird x h0 h1 hxNC
      have hsep2 : ∀ x : X, x ≠ e₀ → x ≠ e₁ →
          ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ U ∪ V = {x}ᶜ ∧ e₀ ∈ U ∧ e₁ ∈ V := by
        intro x hx0 hx1
        have hncx : ¬ IsConnected ({x}ᶜ : Set X) := fun h ↦ (honly2 x h).elim hx0 hx1
        obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hcov⟩ :=
          (not_isConnected_compl_singleton_iff x).mp hncx
        obtain ⟨p, hpU, hpNC⟩ := exists_nonCutPoint_in_cutSide hUo hVo hUne hVne hdisj hcov
        obtain ⟨q, hqV, hqNC⟩ :=
          exists_nonCutPoint_in_cutSide hVo hUo hVne hUne hdisj.symm (by rw [union_comm, hcov])
        rcases honly2 p hpNC with rfl | rfl <;> rcases honly2 q hqNC with rfl | rfl
        · exact False.elim (Set.disjoint_left.mp hdisj hpU hqV)
        · exact ⟨U, V, hUo, hVo, hdisj, hcov, hpU, hqV⟩
        · exact ⟨V, U, hVo, hUo, hdisj.symm, by rw [union_comm, hcov], hqV, hpU⟩
        · exact False.elim (Set.disjoint_left.mp hdisj hpU hqV)
      obtain ⟨φ, _, _⟩ := exists_homeomorph_unitInterval_of_two_endpoints h01 hsep2
      let emb : X → ↥SimpleTriod := fun x ↦ triodBranchMap 0 (φ x)
      have hembCont : Continuous emb := (continuous_triodBranchMap 0).comp φ.continuous
      have hembInj : Injective emb := fun x y h ↦ by
        rcases triodBranchMap_inj h with ⟨_, hφ⟩ | ⟨h0x, h0y⟩
        · exact φ.injective hφ
        · exact φ.injective (h0x.trans h0y.symm)
      exact ⟨emb, (hembCont.isClosedEmbedding hembInj).isEmbedding⟩
  · rw [not_nontrivial_iff_subsingleton] at hnt
    exact ⟨fun _ ↦ triodCenter,
      (continuous_const.isClosedEmbedding fun _ _ _ ↦ Subsingleton.elim _ _).isEmbedding⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4487

end
end _Consolidated_009

-- Source: TbeOp4550.lean
section _Consolidated_010

/-!
# TBE-OP-4550: Perfect preimage with `G_δ`-diagonal need not preserve uniform base at non-isolated

We disprove `QagtPartQ1.LinLinPerfectPreimageGDeltaDiagonalUniformBase`
(F. Lin & S. Lin, QAGT 28(2), Question 3.14, p. 10): there exist regular `T₁` spaces `X` and `Y`
and a perfect map `f : X → Y` such that `X` has a `G_δ`-diagonal and `Y` has a uniform base at
non-isolated points, yet `X` does not have a uniform base at non-isolated points.

## Counterexample

Let `Y := CantorTreePsi` be the Cantor-tree `Ψ`-space with underlying set `2^{<ω} ⊔ 2^ω`, where
each finite binary string `s : List Bool` is isolated and each infinite branch `α : ℕ → Bool` has
clopen basic neighborhoods `N(α, k) = {branch α} ∪ {node (α|_m) | m ≥ k}`. Let
`X := Y × [0, 1]` and `f := Prod.fst : X → Y`.

1. `Y` has a clopen basis and is `T₂`, so `X = Y × [0, 1]` is regular and `T₁`.
2. `f = Prod.fst` is a perfect map because `[0, 1]` is nonempty and compact.
3. Both `Y` and `[0, 1]` have `G_δ`-diagonals, hence so does `X`.
4. `Y` has a uniform base at non-isolated points: at every non-isolated point `branch α`, the only
   members of the standard basis containing it are `N(α, k)` (`k : ℕ`), and all `k ≥ k₀` lie inside
   any given open neighborhood containing `N(α, k₀)`.
5. `X` fails to have a uniform base at non-isolated points: given any topological basis `B` of `X`,
   picking `B_α ∈ B` with `(branch α, 0) ∈ B_α ⊆ N(α, 0) × [0, 1]` yields pairwise distinct sets
   `B_α` (`α ∈ 2^ω`), each containing `(node (α|_{k_α}), 0)` for some `k_α : ℕ`. By pigeonhole on
   uncountable `2^ω` into countable `2^{<ω}`, infinitely many `B_α` contain the same non-isolated
   point `(node s₀, 0)` without lying inside its open neighborhood `{node s₀} × [0, 1]`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4550

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1
open Set Filter Topology

/-- Points of the Cantor-tree `Ψ`-space: either a finite binary string or an infinite branch. -/
inductive CantorTreePsi : Type
  /-- An isolated node corresponding to a finite binary string. -/
  | node (s : List Bool)
  /-- A non-isolated limit point corresponding to an infinite binary sequence. -/
  | branch (α : ℕ → Bool)

/-- The length-`m` prefix of `α : ℕ → Bool` as a `List Bool`. -/
def prefixList (α : ℕ → Bool) (m : ℕ) : List Bool :=
  List.ofFn fun i : Fin m ↦ α i.val

lemma length_prefixList (α : ℕ → Bool) (m : ℕ) : (prefixList α m).length = m :=
  List.length_ofFn

lemma prefixList_eq_imp {α β : ℕ → Bool} {m k : ℕ} (h : prefixList α m = prefixList β m)
    (hk : k < m) : α k = β k := by
  have hget := congrArg (fun l : List Bool ↦ l[k]?) h
  simp only [prefixList, List.getElem?_ofFn, hk, ↓reduceDIte, Option.some.injEq] at hget
  exact hget

/-- Basic neighborhood `N(α, k)` of `branch α` in `CantorTreePsi`. -/
def branchNbhd (α : ℕ → Bool) (k : ℕ) : Set CantorTreePsi :=
  {x | x = .branch α ∨ ∃ m ≥ k, x = .node (prefixList α m)}

lemma branch_mem_branchNbhd (α : ℕ → Bool) (k : ℕ) :
    CantorTreePsi.branch α ∈ branchNbhd α k :=
  Or.inl rfl

lemma branchNbhd_mono {α : ℕ → Bool} {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) :
    branchNbhd α k₂ ⊆ branchNbhd α k₁ := by
  rintro x (rfl | ⟨m, hm, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨m, le_trans h hm, rfl⟩

lemma branchNbhd_disjoint_of_ne {α β : ℕ → Bool} (hne : α ≠ β) :
    ∃ m : ℕ, Disjoint (branchNbhd α m) (branchNbhd β m) := by
  have hex : ∃ n : ℕ, α n ≠ β n := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  obtain ⟨n, hn⟩ := hex
  refine ⟨n + 1, Set.disjoint_left.mpr ?_⟩
  rintro x (rfl | ⟨m₁, hm₁, rfl⟩) (h₂ | ⟨m₂, hm₂, h₂⟩)
  · exact hne (CantorTreePsi.branch.inj h₂)
  · cases h₂
  · cases h₂
  · have hlist : prefixList α m₁ = prefixList β m₂ := CantorTreePsi.node.inj h₂
    have hlen : m₁ = m₂ := by
      have := congrArg List.length hlist
      simpa only [length_prefixList] using this
    subst hlen
    exact hn (prefixList_eq_imp hlist (Nat.lt_of_succ_le hm₁))

instance : TopologicalSpace CantorTreePsi where
  IsOpen U := ∀ α : ℕ → Bool, CantorTreePsi.branch α ∈ U → ∃ k : ℕ, branchNbhd α k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV α hα := by
    obtain ⟨k₁, hk₁⟩ := hU α hα.1
    obtain ⟨k₂, hk₂⟩ := hV α hα.2
    exact ⟨max k₁ k₂, subset_inter ((branchNbhd_mono (le_max_left k₁ k₂)).trans hk₁)
      ((branchNbhd_mono (le_max_right k₁ k₂)).trans hk₂)⟩
  isOpen_sUnion S hS α hα := by
    obtain ⟨U, hUS, hαU⟩ := mem_sUnion.mp hα
    obtain ⟨k, hk⟩ := hS U hUS α hαU
    exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

lemma isOpen_singleton_node (s : List Bool) : IsOpen ({CantorTreePsi.node s} : Set CantorTreePsi) :=
  fun _ h ↦ by cases h

lemma isClosed_singleton_node (s : List Bool) :
    IsClosed ({CantorTreePsi.node s} : Set CantorTreePsi) := by
  rw [← isOpen_compl_iff]
  intro α _
  refine ⟨s.length + 1, ?_⟩
  rintro x (rfl | ⟨m, hm, rfl⟩) hmem
  · cases hmem
  · have hlist : prefixList α m = s := CantorTreePsi.node.inj hmem
    have hlen : m = s.length := by
      have := congrArg List.length hlist
      simpa only [length_prefixList] using this
    omega

lemma isOpen_branchNbhd (α : ℕ → Bool) (k : ℕ) : IsOpen (branchNbhd α k) := by
  intro β hβ
  rcases hβ with h | ⟨_, _, h⟩
  · cases h
    exact ⟨k, subset_rfl⟩
  · cases h

lemma isClosed_branchNbhd (α : ℕ → Bool) (k : ℕ) : IsClosed (branchNbhd α k) := by
  rw [← isOpen_compl_iff]
  intro β hβ
  have hne : α ≠ β := by
    intro heq
    subst heq
    exact hβ (branch_mem_branchNbhd α k)
  obtain ⟨m, hdisj⟩ := branchNbhd_disjoint_of_ne hne
  refine ⟨max k m, ?_⟩
  intro x hx hxα
  have hxm : x ∈ branchNbhd β m := branchNbhd_mono (le_max_right k m) hx
  rcases hxα with rfl | ⟨r, hr, rfl⟩
  · exact Set.disjoint_left.mp hdisj (branch_mem_branchNbhd α m) hxm
  · rcases hxm with h | ⟨r', hr', h⟩
    · cases h
    · have hlist : prefixList α r = prefixList β r' := CantorTreePsi.node.inj h
      have hlen : r = r' := by
        have := congrArg List.length hlist
        simpa only [length_prefixList] using this
      subst hlen
      exact Set.disjoint_left.mp hdisj (Or.inr ⟨r, hr', rfl⟩) (Or.inr ⟨r, hr', hlist.symm ▸ rfl⟩)

lemma isClosed_singleton_branch (α : ℕ → Bool) :
    IsClosed ({CantorTreePsi.branch α} : Set CantorTreePsi) := by
  rw [← isOpen_compl_iff]
  intro β hβ
  refine ⟨0, ?_⟩
  rintro x (rfl | ⟨m, _, rfl⟩) hmem
  · exact hβ hmem
  · cases hmem

instance : T1Space CantorTreePsi where
  t1 x := by
    cases x with
    | node s => exact isClosed_singleton_node s
    | branch α => exact isClosed_singleton_branch α

instance : RegularSpace CantorTreePsi := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | node s₀ =>
    exact ⟨{CantorTreePsi.node s₀}, (isOpen_singleton_node s₀).mem_nhds rfl,
      isClosed_singleton_node s₀, (singleton_subset_iff.mpr hxU).trans hUs⟩
  | branch α =>
    obtain ⟨k, hk⟩ := hUo α hxU
    exact ⟨branchNbhd α k, (isOpen_branchNbhd α k).mem_nhds (branch_mem_branchNbhd α k),
      isClosed_branchNbhd α k, hk.trans hUs⟩

/-- The canonical clopen basis of `CantorTreePsi`. -/
def psiBasis : Set (Set CantorTreePsi) :=
  {V | (∃ s : List Bool, V = {CantorTreePsi.node s}) ∨
    (∃ (α : ℕ → Bool) (k : ℕ), V = branchNbhd α k)}

lemma isTopologicalBasis_psiBasis : TopologicalSpace.IsTopologicalBasis psiBasis := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro V (⟨s, rfl⟩ | ⟨α, k, rfl⟩)
    · exact isOpen_singleton_node s
    · exact isOpen_branchNbhd α k
  · intro x U hxU hUo
    cases x with
    | node s =>
      exact ⟨{CantorTreePsi.node s}, Or.inl ⟨s, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
    | branch α =>
      obtain ⟨k, hk⟩ := hUo α hxU
      exact ⟨branchNbhd α k, Or.inr ⟨α, k, rfl⟩, branch_mem_branchNbhd α k, hk⟩

/-- `CantorTreePsi` has a uniform base at non-isolated points. -/
lemma hasUniformBaseAtNonIsolated_psi : HasUniformBaseAtNonIsolated CantorTreePsi := by
  refine ⟨psiBasis, isTopologicalBasis_psiBasis, ?_⟩
  intro x hnotIso U hUo hxU
  cases x with
  | node s =>
    exact absurd (isOpen_singleton_node s) hnotIso
  | branch α =>
    obtain ⟨k₀, hk₀⟩ := hUo α hxU
    have hsub : {V ∈ psiBasis | CantorTreePsi.branch α ∈ V ∧ ¬ V ⊆ U} ⊆
        (fun k : Fin k₀ ↦ branchNbhd α k.val) '' univ := by
      rintro V ⟨hVB, hαV, hnotSub⟩
      rcases hVB with ⟨s, rfl⟩ | ⟨β, k, rfl⟩
      · cases hαV
      · rcases hαV with h | ⟨_, _, h⟩
        · have hβα : β = α := (CantorTreePsi.branch.inj h).symm
          subst hβα
          have hlt : k < k₀ := by
            by_contra hge
            exact hnotSub ((branchNbhd_mono (Nat.le_of_not_lt hge)).trans hk₀)
          exact ⟨⟨k, hlt⟩, trivial, rfl⟩
        · cases h
    exact ((finite_univ.image _).subset hsub)

/-- The `k`-th open neighborhood of the diagonal of `CantorTreePsi`. -/
def psiDiagOpen (k : ℕ) : Set (CantorTreePsi × CantorTreePsi) :=
  (⋃ s : List Bool, ({CantorTreePsi.node s} : Set CantorTreePsi) ×ˢ {CantorTreePsi.node s}) ∪
    (⋃ α : ℕ → Bool, branchNbhd α k ×ˢ branchNbhd α k)

lemma isOpen_psiDiagOpen (k : ℕ) : IsOpen (psiDiagOpen k) :=
  (isOpen_iUnion fun s ↦ (isOpen_singleton_node s).prod (isOpen_singleton_node s)).union
    (isOpen_iUnion fun α ↦ (isOpen_branchNbhd α k).prod (isOpen_branchNbhd α k))

lemma iInter_psiDiagOpen :
    (⋂ k : ℕ, psiDiagOpen k) = {p : CantorTreePsi × CantorTreePsi | p.1 = p.2} := by
  ext ⟨x, y⟩
  simp only [mem_iInter, mem_ofPred_eq]
  constructor
  · intro hall
    cases x with
    | node s =>
      rcases hall (s.length + 1) with hnode | hbr
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hnode
        have hs : s = t := CantorTreePsi.node.inj ht.1
        have hy : y = .node t := ht.2
        rw [hy, hs]
      · obtain ⟨α, hα⟩ := mem_iUnion.mp hbr
        rcases hα.1 with h | ⟨m, hm, h⟩
        · cases h
        · have hlen : s.length = m := by
            have := congrArg List.length (CantorTreePsi.node.inj h)
            simpa only [length_prefixList] using this
          omega
    | branch α =>
      rcases hall 0 with hnode | hbr
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hnode
        cases ht.1
      · obtain ⟨γ, hγ⟩ := mem_iUnion.mp hbr
        have hαγ : α = γ := by
          rcases hγ.1 with h | ⟨_, _, h⟩
          · exact CantorTreePsi.branch.inj h
          · cases h
        subst hαγ
        cases y with
        | branch β =>
          rcases hγ.2 with h | ⟨_, _, h⟩
          · exact congrArg CantorTreePsi.branch (CantorTreePsi.branch.inj h).symm
          · cases h
        | node t =>
          rcases hall (t.length + 1) with hn2 | hb2
          · obtain ⟨u, hu⟩ := mem_iUnion.mp hn2
            cases hu.1
          · obtain ⟨δ, hδ⟩ := mem_iUnion.mp hb2
            rcases hδ.2 with h | ⟨m, hm, h⟩
            · cases h
            · have hlen : t.length = m := by
                have := congrArg List.length (CantorTreePsi.node.inj h)
                simpa only [length_prefixList] using this
              omega
  · rintro rfl k
    cases x with
    | node s => exact Or.inl (mem_iUnion.mpr ⟨s, rfl, rfl⟩)
    | branch α => exact Or.inr (mem_iUnion.mpr ⟨α, branch_mem_branchNbhd α k,
        branch_mem_branchNbhd α k⟩)

/-- The counterexample domain `X = CantorTreePsi × [0, 1]`. -/
abbrev CounterX : Type := CantorTreePsi × unitInterval

lemma hasGDeltaDiagonal_counterX : HasGDeltaDiagonal CounterX := by
  let U : ℕ → Set (CounterX × CounterX) := fun k ↦
    {p | (p.1.1, p.2.1) ∈ psiDiagOpen k ∧ dist p.1.2 p.2.2 < ((k + 1 : ℕ) : ℝ)⁻¹}
  have hUopen : ∀ k, IsOpen (U k) := fun k ↦
    ((isOpen_psiDiagOpen k).preimage
      ((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))).inter
      (isOpen_lt (continuous_dist.comp
        ((continuous_snd.comp continuous_fst).prodMk (continuous_snd.comp continuous_snd)))
        continuous_const)
  have heq : (⋂ k : ℕ, U k) = {p : CounterX × CounterX | p.1 = p.2} := by
    ext ⟨⟨x₁, t₁⟩, ⟨x₂, t₂⟩⟩
    simp only [U, mem_iInter, mem_ofPred_eq, Prod.mk.injEq]
    constructor
    · intro h
      have hx : x₁ = x₂ := by
        have hmem : (x₁, x₂) ∈ ⋂ k : ℕ, psiDiagOpen k := mem_iInter.mpr fun k ↦ (h k).1
        rw [iInter_psiDiagOpen] at hmem
        exact hmem
      have ht : t₁ = t₂ := by
        apply eq_of_dist_eq_zero
        by_contra hne
        have hpos : 0 < dist t₁ t₂ := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        have hlt := (h k).2
        rw [one_div] at hk
        push_cast at hlt
        linarith
      exact ⟨hx, ht⟩
    · rintro ⟨rfl, rfl⟩ k
      refine ⟨?_, ?_⟩
      · have hmem : (x₁, x₁) ∈ ⋂ j : ℕ, psiDiagOpen j := by
          rw [iInter_psiDiagOpen]
          rfl
        exact mem_iInter.mp hmem k
      · simp only [dist_self, inv_pos, Nat.cast_pos]
        exact Nat.succ_pos k
  rw [HasGDeltaDiagonal, ← heq]
  exact IsGδ.iInter_of_isOpen hUopen

lemma isPerfectMap_fst : IsPerfectMap (Prod.fst : CounterX → CantorTreePsi) := by
  refine ⟨continuous_fst, isClosedMap_fst_of_compactSpace, fun y ↦ ⟨(y, 0), rfl⟩, fun y ↦ ?_⟩
  have hpre : (Prod.fst : CounterX → CantorTreePsi) ⁻¹' {y} =
      ({y} : Set CantorTreePsi) ×ˢ univ := by
    ext ⟨a, t⟩
    simp only [mem_preimage, mem_singleton_iff, mem_prod, mem_univ, and_true]
  rw [hpre]
  exact isCompact_singleton.prod isCompact_univ

lemma not_isOpen_singleton_node_zero (s : List Bool) :
    ¬ IsOpen ({(CantorTreePsi.node s, (0 : unitInterval))} : Set CounterX) := by
  intro ho
  have hpre : IsOpen ((fun t : unitInterval ↦ (CantorTreePsi.node s, t)) ⁻¹'
      {(CantorTreePsi.node s, (0 : unitInterval))}) :=
    ho.preimage (continuous_const.prodMk continuous_id)
  have h0 : (0 : unitInterval) ∈ (fun t : unitInterval ↦ (CantorTreePsi.node s, t)) ⁻¹'
      {(CantorTreePsi.node s, (0 : unitInterval))} := rfl
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hpre 0 h0
  let δ : ℝ := min (ε / 2) 1
  have hδpos : 0 < δ := lt_min (half_pos hεpos) zero_lt_one
  have hδle : δ ≤ 1 := min_le_right _ _
  let t₁ : unitInterval := ⟨δ, le_of_lt hδpos, hδle⟩
  have ht₁mem : t₁ ∈ Metric.ball (0 : unitInterval) ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |δ - (0 : ℝ)| < ε
    rw [sub_zero, abs_of_pos hδpos]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hεpos)
  have heq := hεsub ht₁mem
  have hval : (t₁ : ℝ) = 0 := congrArg (fun p : CounterX ↦ (p.2 : ℝ)) heq
  exact ne_of_gt hδpos hval

lemma not_countable_cantor : ¬ Countable (ℕ → Bool) := by
  intro h
  have _ : Nonempty (ℕ → Bool) := ⟨fun _ ↦ false⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  have hgn : g n n = !(g n n) := congrFun hn n
  cases hval : g n n <;> simp [hval] at hgn

/-- `CantorTreePsi × [0, 1]` does not have a uniform base at non-isolated points. -/
lemma not_hasUniformBaseAtNonIsolated_counterX : ¬ HasUniformBaseAtNonIsolated CounterX := by
  rintro ⟨B, hB, hunif⟩
  have hchoose : ∀ α : ℕ → Bool, ∃ V ∈ B,
      (CantorTreePsi.branch α, (0 : unitInterval)) ∈ V ∧
      V ⊆ branchNbhd α 0 ×ˢ (univ : Set unitInterval) := by
    intro α
    exact hB.exists_subset_of_mem_open ⟨branch_mem_branchNbhd α 0, trivial⟩
      ((isOpen_branchNbhd α 0).prod isOpen_univ)
  choose V hVB hVmem hVsub using hchoose
  have hVinj : Function.Injective V := by
    intro α β heq
    have hmem : (CantorTreePsi.branch α, (0 : unitInterval)) ∈
        branchNbhd β 0 ×ˢ (univ : Set unitInterval) := hVsub β (heq ▸ hVmem α)
    rcases hmem.1 with h | ⟨_, _, h⟩
    · exact CantorTreePsi.branch.inj h
    · cases h
  have hchooseK : ∀ α : ℕ → Bool, ∃ k : ℕ,
      (CantorTreePsi.node (prefixList α k), (0 : unitInterval)) ∈ V α := by
    intro α
    have hVo : IsOpen (V α) := hB.isOpen (hVB α)
    have hpre : IsOpen ((fun y : CantorTreePsi ↦ (y, (0 : unitInterval))) ⁻¹' V α) :=
      hVo.preimage (continuous_id.prodMk continuous_const)
    obtain ⟨k, hk⟩ := hpre α (hVmem α)
    exact ⟨k, hk (Or.inr ⟨k, le_rfl, rfl⟩)⟩
  choose k hk using hchooseK
  let s : (ℕ → Bool) → List Bool := fun α ↦ prefixList α (k α)
  have hexInf : ∃ s₀ : List Bool, {α : ℕ → Bool | s α = s₀}.Infinite := by
    by_contra hall
    push Not at hall
    have hcov : (univ : Set (ℕ → Bool)) = ⋃ s₀ : List Bool, {α : ℕ → Bool | s α = s₀} := by
      ext α
      simp only [mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq', s]
    have hcount : (univ : Set (ℕ → Bool)).Countable := by
      rw [hcov]
      exact countable_iUnion fun s₀ ↦ (hall s₀).countable
    exact not_countable_cantor (countable_univ_iff.mp hcount)
  obtain ⟨s₀, hs₀Inf⟩ := hexInf
  let x₀ : CounterX := (CantorTreePsi.node s₀, (0 : unitInterval))
  let U₀ : Set CounterX := ({CantorTreePsi.node s₀} : Set CantorTreePsi) ×ˢ univ
  have hU₀open : IsOpen U₀ := (isOpen_singleton_node s₀).prod isOpen_univ
  have hx₀U₀ : x₀ ∈ U₀ := ⟨rfl, trivial⟩
  have hfin := hunif x₀ (not_isOpen_singleton_node_zero s₀) U₀ hU₀open hx₀U₀
  have himgSub : V '' {α : ℕ → Bool | s α = s₀} ⊆ {W ∈ B | x₀ ∈ W ∧ ¬ W ⊆ U₀} := by
    rintro W ⟨α, hα, rfl⟩
    refine ⟨hVB α, ?_, ?_⟩
    · have hα' : prefixList α (k α) = s₀ := hα
      change (CantorTreePsi.node s₀, (0 : unitInterval)) ∈ V α
      rw [← hα']
      exact hk α
    · intro hsub
      have hmem := hsub (hVmem α)
      cases hmem.1
  exact (hs₀Inf.image hVinj.injOn) (hfin.subset himgSub)

/-- **TBE-OP-4550** is false: the projection `CantorTreePsi × [0, 1] → CantorTreePsi` is a perfect
map from a regular `T₁` space with a `G_δ`-diagonal onto a space with a uniform base at
non-isolated points, yet the domain has no uniform base at non-isolated points. -/
theorem disproved : ¬ QagtPartQ1.LinLinPerfectPreimageGDeltaDiagonalUniformBase := by
  intro h
  exact not_hasUniformBaseAtNonIsolated_counterX
    (h CounterX CantorTreePsi Prod.fst inferInstance inferInstance
      hasGDeltaDiagonal_counterX isPerfectMap_fst hasUniformBaseAtNonIsolated_psi)

end TopologyByExample.OpenProblems.Solutions.TbeOp4550

end
end _Consolidated_010

-- Source: TbeOp4735.lean
section _Consolidated_011

/-!
# TBE-OP-4735: `ℒ-wid = S-wid` for a nonempty class of ordinary ANR-compacta

We prove `QagtPartQ1.FedorchukClassOfOrdinaryANRsHasSWid`, recorded from V. V. Fedorchuk,
*Questions on dimensions modulo simplicial complexes. II. Infinite-dimensional spaces*,
Questions Answers Gen. Topology 28 (2010) 27–53, Question 3.4 (the source was read): if every
member of a nonempty class `ℒ` of ANR-compacta is ordinary, does `ℒ-wid = S-wid` hold?

The answer to the question as printed follows from Theorem 2.15 and Proposition 2.25 of the same
paper: they give `S-wid ⊂ ℒ-wid ⊂ L-wid` for every `L ∈ ℒ`, and `L-wid = S-wid` when `L` is
ordinary. The source defines `ℒ-wid` through maps into cones over the members of `ℒ`; the
catalogue statement uses instead partial maps on closed sets and their extensions over open
neighbourhoods (as in Definition 1.21 of part I), for both `ℒ-wid` and ordinariness. The two
formulations are not literally the same, and the proof below works with the catalogue's.

The proof does not use those results. Ordinariness of each member `L` gives that a Smirnov weakly
infinite-dimensional space `X` is `L`-wid, and the `L`-wid condition applied to a constant
sequence gives the extension of a map from a closed subset of `X` over an open neighbourhood
(`FedorchukDim.exists_open_extension_of_isLWid`). The Smirnov condition applied to the pairs
`(F n, (W n)ᶜ)` then gives a finite inessential subsequence
(`FedorchukDim.isInessentialPCSeq_of_isSmirnovWid`). For the converse, a colouring constant at
one member reduces `ℒ-wid` to `L-wid`, which equals `S-wid` by
ordinariness. The argument through the pairs `(F n, (W n)ᶜ)` and pasting was proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean; obtaining the neighbourhood extensions from ordinariness is the agents' own change.
It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4735

open TopologyByExample.OpenProblems.QagtPartQ1 TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4735.** For a nonempty class `ℒ` of ordinary ANR-compacta, a space is `ℒ`-wid if and
only if it is Smirnov weakly infinite-dimensional. -/
theorem proved : FedorchukClassOfOrdinaryANRsHasSWid := by
  intro ι L tL X _ hι hL
  obtain ⟨i₀⟩ := hι
  constructor
  · intro h
    exact ((hL i₀).2 X).1 ⟨h.1, h.2.1, fun F f hf => h.2.2 (fun _ => i₀) F f hf⟩
  · intro hS
    refine ⟨hS.1, hS.2.1, fun c F f hf => ?_⟩
    exact @isInessentialPCSeq_of_isSmirnovWid X _ hS (fun n => L (c n)) (fun n => tL (c n))
      (fun n => (hL (c n)).1.1) F f (fun n => (hf n).1) fun n =>
        @exists_open_extension_of_isLWid (L (c n)) (tL (c n)) X _
          (((hL (c n)).2 X).2 hS) (F n) (hf n).1 (f n) (hf n).2

end TopologyByExample.OpenProblems.Solutions.TbeOp4735

end
end _Consolidated_011
