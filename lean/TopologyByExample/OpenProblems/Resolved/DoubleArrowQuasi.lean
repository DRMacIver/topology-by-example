/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Spaces.DoubleArrow

/-!
# A quasitopological group whose compact subspaces are first countable

The Boolean group on the double arrow space `X` gets the finest topology such that all translates
of the inclusion of `X` are continuous. It is a Hausdorff quasitopological group. A compact subset
is covered by finitely many translates of `X`, because otherwise it contains an infinite set all
of whose subsets are closed. So compact subspaces are first countable, but `X` is a compact
subspace that is not metrizable. This answers TBE-OP-3226, which comes from *Topological Groups and
Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DoubleArrowQuasi

private abbrev X : Type := DoubleArrow

/-- The Boolean group on `X`. -/
private noncomputable abbrev B : Type := X →₀ ZMod 2

/-- The letters. -/
private noncomputable def e (x : X) : B := Finsupp.single x 1

private noncomputable instance top : TopologicalSpace B where
  IsOpen U := ∀ u : B, IsOpen {x : X | u + e x ∈ U}
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV u := (hU u).inter (hV u)
  isOpen_sUnion S hS u := by
    have : {x : X | u + e x ∈ ⋃₀ S} = ⋃ U ∈ S, {x | u + e x ∈ U} := by ext; simp
    rw [this]
    exact isOpen_biUnion fun U hU ↦ hS U hU u

private theorem isOpen_iff {U : Set B} : IsOpen U ↔ ∀ u : B, IsOpen {x : X | u + e x ∈ U} := Iff.rfl

private theorem continuous_line (u : B) : Continuous fun x : X ↦ u + e x := ⟨fun _ hU ↦ hU u⟩

private theorem continuous_translate (g : B) : Continuous fun h : B ↦ g + h :=
  ⟨fun U hU u ↦ by
    have : {x : X | u + e x ∈ (fun h : B ↦ g + h) ⁻¹' U} = {x | g + u + e x ∈ U} := by
      ext x
      simp [add_assoc]
    rw [this]
    exact hU _⟩

private theorem add_self (g : B) : g + g = 0 := by
  ext x
  exact CharTwo.add_self_eq_zero (g x)

private theorem neg_eq (g : B) : -g = g := neg_eq_of_add_eq_zero_left (add_self g)

private noncomputable instance : TopologicalSpace (Multiplicative B) := top

private theorem quasi : IsQuasitopologicalGroup (Multiplicative B) := by
  refine ⟨⟨fun g ↦ continuous_translate g.toAdd, fun g ↦ ?_⟩, ?_⟩
  · refine (continuous_translate g.toAdd).congr fun x ↦ ?_
    exact add_comm g.toAdd _
  · exact continuous_id.congr fun x ↦ (neg_eq (Multiplicative.toAdd x)).symm

open Classical in
/-- The parity of the number of points in `C`. -/
private noncomputable def parity (C : Set X) : B →+ ZMod 2 :=
  Finsupp.liftAddHom fun x ↦ if x ∈ C then AddMonoidHom.id _ else 0

open Classical in
private theorem parity_e (C : Set X) (x : X) : parity C (e x) = if x ∈ C then 1 else 0 := by
  rw [parity, e, Finsupp.liftAddHom_apply_single]
  split <;> rfl

private theorem isOpen_parity {C : Set X} (hC : IsClopen C) (a : ZMod 2) :
    IsOpen {g : B | parity C g = a} := by
  classical
  intro u
  have : {x : X | u + e x ∈ {g : B | parity C g = a}} =
      (C ∩ {_x | parity C u + 1 = a}) ∪ (Cᶜ ∩ {_x | parity C u + 0 = a}) := by
    ext x
    by_cases hx : x ∈ C <;> simp [parity_e, hx]
  rw [this]
  refine IsOpen.union (hC.isOpen.inter ?_) (hC.compl.isOpen.inter ?_) <;>
    exact isOpen_const

private theorem exists_parity {g : B} (hg : g ≠ 0) : ∃ C, IsClopen C ∧ parity C g ≠ 0 := by
  classical
  obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.2 hg
  obtain ⟨C, hC, hxC, hCg⟩ := (isTopologicalBasis_isClopen (X := X)).exists_subset_of_mem_open
    (show x ∈ ((g.support.erase x : Finset X) : Set X)ᶜ by simp)
    (Finset.finite_toSet _).isClosed.isOpen_compl
  refine ⟨C, hC, ?_⟩
  have h : parity C g = g x := by
    rw [parity, Finsupp.liftAddHom_apply, Finsupp.sum, Finset.sum_eq_single x]
    · rw [ite_eq_left hxC]
      rfl
    · intro y hy hyx
      rw [ite_eq_right fun h ↦ hCg h (by simpa [hyx] using hy)]
      rfl
    · intro h
      exact (h hx).elim
  rw [h]
  exact Finsupp.mem_support_iff.1 hx

private theorem t2 : T2Space B := by
  refine ⟨fun g h hgh ↦ ?_⟩
  obtain ⟨C, hC, h1⟩ := exists_parity (sub_ne_zero.2 hgh)
  refine ⟨_, _, isOpen_parity hC (parity C g), isOpen_parity hC (parity C h), rfl, rfl,
    disjoint_left.2 fun x h2 h3 ↦ h1 ?_⟩
  rw [map_sub, sub_eq_zero]
  exact (show parity C x = _ from h2).symm.trans h3

private theorem e_injective : Injective e := Finsupp.single_left_injective one_ne_zero

/-- A line: a translate of the space. -/
private noncomputable def line (u : B) : Set B := range fun x : X ↦ u + e x

/-- Two different points are on finitely many common lines. -/
private theorem finite_lines {g h : B} (hgh : g ≠ h) : {u | g ∈ line u ∧ h ∈ line u}.Finite := by
  classical
  refine ((g + h).support.finite_toSet.image fun x ↦ g + e x).subset ?_
  rintro u ⟨⟨x, hx⟩, ⟨y, hy⟩⟩
  have hx' : u + e x = g := hx
  have hy' : u + e y = h := hy
  have hxy : y ≠ x := by
    rintro rfl
    exact hgh (hx'.symm.trans hy')
  refine ⟨x, ?_, ?_⟩
  · have : g + h = e x + e y := by
      rw [← hx', ← hy', add_add_add_comm, add_self, zero_add]
    rw [this, Finset.mem_coe, Finsupp.mem_support_iff, Finsupp.add_apply, e, e,
      Finsupp.single_eq_same, Finsupp.single_eq_of_ne hxy.symm, add_zero]
    exact one_ne_zero
  · change g + e x = u
    rw [← hx', add_assoc, add_self, add_zero]

private theorem exists_lines {K : Set B} (hK : IsCompact K) :
    ∃ T : Set B, T.Finite ∧ K ⊆ ⋃ u ∈ T, line u := by
  classical
  have := t2
  by_contra! hcon
  -- each finite set has a point of `K` off all lines through two of its points
  obtain ⟨x₀⟩ : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    exact DoubleArrow.not_metrizableSpace inferInstance
  have step : ∀ s : Finset B, ∃ y ∈ K, y ∉ s ∧ ∀ g ∈ s, ∀ h ∈ s, g ≠ h → ∀ u, g ∈ line u →
      h ∈ line u → y ∉ line u := by
    intro s
    let T : Set B := (⋃ g ∈ s, ⋃ h ∈ s, {u | g ≠ h ∧ g ∈ line u ∧ h ∈ line u}) ∪
      (fun g ↦ g + e x₀) '' s
    have hT : T.Finite := by
      refine (s.finite_toSet.biUnion fun g _ ↦ s.finite_toSet.biUnion fun h _ ↦ ?_).union
        (s.finite_toSet.image _)
      by_cases hgh : g = h
      · exact finite_empty.subset fun u hu ↦ (hu.1 hgh).elim
      · exact (finite_lines hgh).subset fun u hu ↦ hu.2
    obtain ⟨y, hyK, hy⟩ := not_subset.1 (hcon T hT)
    simp only [mem_iUnion, not_exists] at hy
    refine ⟨y, hyK, fun hys ↦ ?_, fun g hg h hh hgh u h1 h2 h3 ↦ ?_⟩
    · refine hy _ (Or.inr ⟨y, hys, rfl⟩) ⟨x₀, ?_⟩
      change y + e _ + e _ = y
      rw [add_assoc, add_self, add_zero]
    · exact hy u (Or.inl (mem_iUnion₂.2 ⟨g, hg, mem_iUnion₂.2 ⟨h, hh, hgh, h1, h2⟩⟩)) h3
  choose f hfK hfs hf using step
  let s : ℕ → Finset B := fun n ↦ Nat.rec ∅ (fun _ s ↦ insert (f s) s) n
  have hs : ∀ n, s (n + 1) = insert (f (s n)) (s n) := fun _ ↦ rfl
  have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]
    exact Finset.subset_insert _ _
  let g : ℕ → B := fun n ↦ f (s n)
  have hg : ∀ i j, i < j → g i ∈ s j := fun i j hij ↦
    hmono (show i + 1 ≤ j from hij) (by rw [hs]; exact Finset.mem_insert_self _ _)
  have hinj : ∀ i j, i < j → g i ≠ g j := fun i j hij h ↦ hfs (s j) (by
    change g j ∈ s j
    rw [← h]
    exact hg i j hij)
  have hginj : Injective g := fun i j h ↦ by
    by_contra hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact hinj _ _ h' h
    · exact hinj _ _ h' h.symm
  -- a line contains at most two terms
  have hline : ∀ u, {n | g n ∈ line u}.Finite := fun u ↦ by
    by_contra hinf
    obtain ⟨i, hi, -⟩ := (Set.Infinite.exists_gt hinf 0)
    obtain ⟨j, hj, hij⟩ := (Set.Infinite.exists_gt hinf i)
    obtain ⟨k, hk, hjk⟩ := (Set.Infinite.exists_gt hinf j)
    exact hf (s k) (g i) (hg i k (hij.trans hjk)) (g j) (hg j k hjk) (hinj i j hij) u hi hj hk
  have hclosed : ∀ N : Set ℕ, IsClosed (g '' N) := fun N ↦ ⟨fun u ↦ by
    have h1 : {x : X | u + e x ∈ g '' N}.Finite := by
      refine Set.Finite.of_finite_image (f := fun x ↦ u + e x)
        (((hline u).image g).subset ?_) fun x _ y _ h ↦ e_injective (add_left_cancel h)
      rintro _ ⟨x, ⟨n, -, hn⟩, rfl⟩
      exact ⟨n, ⟨x, hn.symm⟩, hn⟩
    exact h1.isClosed.isOpen_compl⟩
  have hD : IsCompact (range g) := hK.of_isClosed_subset (by simpa using hclosed univ)
    (range_subset_iff.2 fun n ↦ hfK _)
  have : DiscreteTopology (range g) := by
    refine discreteTopology_iff_forall_isClosed.2 fun T ↦ ?_
    have : T = Subtype.val ⁻¹' (g '' {n | (⟨g n, n, rfl⟩ : range g) ∈ T}) := by
      ext ⟨_, n, rfl⟩
      constructor
      · exact fun h ↦ ⟨n, h, rfl⟩
      · rintro ⟨m, hm, h⟩
        have : m = n := hginj h
        exact this ▸ hm
    rw [this]
    exact (hclosed _).preimage continuous_subtypeVal
  have := isCompact_iff_compactSpace.1 hD
  have : Finite (range g) := finite_of_compact_of_discrete
  exact infinite_range_of_injective hginj (toFinite _)

private theorem firstCountable {K : Set B} (hK : IsCompact K) : FirstCountableTopology K := by
  have := t2
  obtain ⟨T, hT, hKT⟩ := exists_lines hK
  refine ⟨fun p ↦ ?_⟩
  have hl : ∀ u, (𝓝[line u] p.val).IsCountablyGenerated := fun u ↦ by
    have he : IsClosedEmbedding fun x : X ↦ u + e x :=
      (continuous_line u).isClosedEmbedding fun x y h ↦ e_injective (add_left_cancel h)
    by_cases hp : p.val ∈ line u
    · obtain ⟨x, hx⟩ := hp
      rw [← hx, show line u = range fun x : X ↦ u + e x from rfl, ← image_univ,
        ← he.isEmbedding.map_nhdsWithin_eq, nhdsWithin_univ]
      infer_instance
    · rw [notMem_closure_iff_nhdsWithin_eq_bot.1
        (by rwa [IsClosed.closure_eq (s := line u) he.isClosed_range] : p.val ∉ closure (line u))]
      infer_instance
  have h1 : (𝓝[⋃ u ∈ T, line u] p.val).IsCountablyGenerated := by
    clear hKT
    induction T, hT using Set.Finite.induction_on with
    | empty =>
      simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, nhdsWithin_empty]
      infer_instance
    | @insert u T _ _ ih =>
      rw [biUnion_insert, nhdsWithin_union]
      have := hl u
      infer_instance
  have h2 : 𝓝 p = comap Subtype.val (𝓝[⋃ u ∈ T, line u] p.val) := by
    rw [nhds_subtype_eq_comap, nhdsWithin, comap_inf, comap_principal,
      show (Subtype.val ⁻¹' ⋃ u ∈ T, line u : Set K) = univ from
        eq_univ_of_forall fun q ↦ hKT q.property, principal_univ, inf_top_eq]
  rw [h2]
  infer_instance

/-- There is a Hausdorff quasitopological group with a compact subspace that is not metrizable in
which all compact subspaces are first countable. -/
public theorem op3226 :
    ¬ ArhangelskiiTkachenkoGroups1.At335QuasiFirstCountableCompactSubspacesMetrizable := by
  intro h
  have := t2
  have hc : Continuous fun x : X ↦ 0 + e x := continuous_line 0
  have h1 : MetrizableSpace (range fun x : X ↦ 0 + e x) :=
    h (Multiplicative B) quasi t2 (fun K hK ↦ firstCountable hK) _ (isCompact_range hc)
  have he := (hc.isClosedEmbedding
    fun x y h ↦ e_injective (add_left_cancel h)).isEmbedding.toHomeomorph
  exact DoubleArrow.not_metrizableSpace he.isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Resolved.DoubleArrowQuasi
