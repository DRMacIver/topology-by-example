/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Pluming degree at most `κ` gives compact sets of type at most `κ`

We prove that in a regular space `X` with a pluming `{𝒢 i : i ∈ ι}` (a family of open covers such
that, whenever `x ∈ G i ∈ 𝒢 i` for all `i`, the set `C = ⋂ i, closure (G i)` is compact and every
open set containing `C` contains a finite intersection of the sets `closure (G i)`), every compact
set `K` lies in a compact set `L` having a neighbourhood base of cardinality at most
`max ℵ₀ #ι`. The `T₁` axiom is not used.

Source question: A. García-Máynez, "A characterization of `T₃` spaces of countable type",
*Topology Proceedings* 10 (1985), 151–158: the question is on p. 152 and the definition of a
pluming on p. 153 (both read). It is also Contributed Problem A20 in E. Pearl, *Problems from
Topology Proceedings* (2003).

The argument: work in `P = K × X`, which is regular, and let `D` be the diagonal of `K`, a compact
subset of `P`. For each `i`, finitely many open sets `V` cover `K`, each with `closure V ⊆ G` for
some `G ∈ 𝒢 i`; the union of the rectangles `(K ∩ V) × V` is an open neighbourhood `R i 0` of `D`.
Regularity gives open neighbourhoods `R i (n + 1)` of `D` with `closure (R i (n + 1)) ⊆ R i n`.
Every ultrafilter containing all `R i n` converges to a point of `M = ⋂ i n, R i n`: its first
projection converges to some `p ∈ K`; for each `i` it contains one rectangle, which places `p` in
a member `G i` of `𝒢 i` whose closure lies in the second projection; the pluming condition at `p`
then makes the second projection converge to a point `q`, and `(p, q) ∈ M`. Hence `M` is compact
and every open set containing `M` contains a finite intersection of the `R i n`. Then
`L = Prod.snd '' M` and the images of the finite intersections form the required base.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. No published source recording this answer was
found; the argument may well be known. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3784

section Ultra

variable {P : Type*} [TopologicalSpace P]

/-- A point to which an ultrafilter converges lies in the closure of each member. -/
theorem mem_closure_of_ultrafilter {𝒰 : Ultrafilter P} {z : P} (h : (𝒰 : Filter P) ≤ 𝓝 z)
    {s : Set P} (hs : s ∈ 𝒰) : z ∈ closure s :=
  mem_closure_iff_nhds.2 fun _ ht => Ultrafilter.nonempty_of_mem (Filter.inter_mem (h ht) hs)

/-- An ultrafilter containing every open neighbourhood of a compact set `C` converges to a point
of `C`. -/
theorem exists_le_nhds_of_isCompact {C : Set P} (hC : IsCompact C) (𝒱 : Ultrafilter P)
    (h : ∀ W, IsOpen W → C ⊆ W → W ∈ 𝒱) : ∃ q ∈ C, (𝒱 : Filter P) ≤ 𝓝 q := by
  by_contra! hne
  have hO : ∀ q ∈ C, ∃ O : Set P, IsOpen O ∧ q ∈ O ∧ O ∉ 𝒱 := by
    intro q hq
    obtain ⟨O, hO, hOV⟩ := Filter.not_le.1 (hne q hq)
    obtain ⟨O', hO'O, hO'o, hqO'⟩ := mem_nhds_iff.1 hO
    exact ⟨O', hO'o, hqO', fun h' => hOV (mem_of_superset h' hO'O)⟩
  choose! O hOo hqO hOV using hO
  obtain ⟨t, htC, hCt⟩ :=
    hC.elim_nhds_subcover O fun q hq => (hOo q hq).mem_nhds (hqO q hq)
  have hmem := h _ (isOpen_biUnion fun q hq => hOo q (htC q hq)) hCt
  obtain ⟨q, hq, hqV⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).1 hmem
  exact hOV q (htC q hq) hqV

end Ultra

/-- The core construction: a compact set `K` in a regular space with a pluming indexed by `ι`
lies in a compact set `L` with a neighbourhood base indexed by `Finset (ι × ℕ)`. -/
theorem exists_compact_nhds_base {X : Type} [TopologicalSpace X] [RegularSpace X] {ι : Type}
    (𝒢 : ι → Set (Set X)) (h𝒢 : ∀ i, (∀ U ∈ 𝒢 i, IsOpen U) ∧ ⋃₀ 𝒢 i = Set.univ)
    (hpl : ∀ (x : X) (G : ι → Set X), (∀ i, G i ∈ 𝒢 i ∧ x ∈ G i) →
        IsCompact (⋂ i, closure (G i)) ∧
        ∀ W : Set X, IsOpen W → (⋂ i, closure (G i)) ⊆ W →
          ∃ F : Finset ι, (⋂ i ∈ F, closure (G i)) ⊆ W)
    {K : Set X} (hK : IsCompact K) :
    ∃ L : Set X, IsCompact L ∧ K ⊆ L ∧
      ∃ B : Finset (ι × ℕ) → Set X, (∀ F, IsOpen (B F) ∧ L ⊆ B F) ∧
        ∀ W : Set X, IsOpen W → L ⊆ W → ∃ F, B F ⊆ W := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  -- Step 1: finite covers of `K` by sets whose closures lie in members of `𝒢 i`.
  have h1 : ∀ i (x : X), ∃ G V : Set X, G ∈ 𝒢 i ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ G := by
    intro i x
    have hx : x ∈ ⋃₀ 𝒢 i := by rw [(h𝒢 i).2]; trivial
    obtain ⟨G, hG, hxG⟩ := hx
    obtain ⟨t, ht, htc, htG⟩ :=
      exists_mem_nhds_isClosed_subset (((h𝒢 i).1 G hG).mem_nhds hxG)
    exact ⟨G, interior t, hG, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
      (closure_minimal interior_subset htc).trans htG⟩
  choose G V hG hVo hxV hVG using h1
  have h2 : ∀ i, ∃ T : Finset X, K ⊆ ⋃ x ∈ T, V i x := fun i => by
    obtain ⟨T, -, hT⟩ :=
      hK.elim_nhds_subcover (V i) fun x _ => (hVo i x).mem_nhds (hxV i x)
    exact ⟨T, hT⟩
  choose T hT using h2
  let D : Set (K × X) := range fun k : K => (k, (k : X))
  have hDc : IsCompact D := isCompact_range (by fun_prop)
  let R0 : ι → Set (K × X) := fun i => ⋃ x ∈ T i, (Subtype.val ⁻¹' V i x) ×ˢ V i x
  have hR0o : ∀ i, IsOpen (R0 i) := fun i =>
    isOpen_biUnion fun x _ => ((hVo i x).preimage continuous_subtypeVal).prod (hVo i x)
  have hR0D : ∀ i, D ⊆ R0 i := by
    rintro i _ ⟨k, rfl⟩
    obtain ⟨x, hx, hkx⟩ := mem_iUnion₂.1 (hT i k.property)
    exact mem_iUnion₂.2 ⟨x, hx, hkx, hkx⟩
  -- Step 2: shrinking neighbourhoods of the diagonal.
  have hshr : ∀ S : Set (K × X), IsOpen S ∧ D ⊆ S →
      ∃ S' : Set (K × X), (IsOpen S' ∧ D ⊆ S') ∧ closure S' ⊆ S := fun S hS => by
    obtain ⟨S', h1, h2, h3⟩ := hDc.exists_isOpen_closure_subset (hS.1.mem_nhdsSet.2 hS.2)
    exact ⟨S', ⟨h1, h2⟩, h3⟩
  choose! sh hsh hshc using hshr
  let R : ι → ℕ → Set (K × X) := fun i n => sh^[n] (R0 i)
  have hRgood : ∀ i n, IsOpen (R i n) ∧ D ⊆ R i n := by
    intro i n
    induction n with
    | zero => exact ⟨hR0o i, hR0D i⟩
    | succ n ih =>
      simp only [R, Function.iterate_succ_apply'] at ih ⊢
      exact hsh _ ih
  have hRcl : ∀ i n, closure (R i (n + 1)) ⊆ R i n := by
    intro i n
    simp only [R, Function.iterate_succ_apply']
    exact hshc _ (hRgood i n)
  let M : Set (K × X) := ⋂ i, ⋂ n, R i n
  -- Step 3: ultrafilters containing every `R i n` converge to points of `M`.
  have key : ∀ 𝒰 : Ultrafilter (K × X), (∀ i n, R i n ∈ 𝒰) →
      ∃ z ∈ M, (𝒰 : Filter (K × X)) ≤ 𝓝 z := by
    intro 𝒰 h𝒰
    obtain ⟨p, -, hp⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map Prod.fst) (by simp)
    have hj : ∀ i, ∃ x ∈ T i, (Subtype.val ⁻¹' V i x) ×ˢ V i x ∈ 𝒰 := fun i =>
      (Ultrafilter.finite_biUnion_mem_iff (T i).finite_toSet).1 (h𝒰 i 0)
    choose j hjT hj𝒰 using hj
    have hpG : ∀ i, G i (j i) ∈ 𝒢 i ∧ (p : X) ∈ G i (j i) := fun i => by
      refine ⟨hG i (j i), hVG i (j i) ?_⟩
      have hmem : Subtype.val ⁻¹' V i (j i) ∈ 𝒰.map Prod.fst :=
        Ultrafilter.mem_map.2 (mem_of_superset (hj𝒰 i) fun z hz => hz.1)
      exact map_mem_closure continuous_subtypeVal (mem_closure_of_ultrafilter hp hmem)
        fun z hz => hz
    obtain ⟨hCc, hCW⟩ := hpl p (fun i => G i (j i)) hpG
    obtain ⟨q, -, hq⟩ := exists_le_nhds_of_isCompact hCc (𝒰.map Prod.snd)
      fun W hW hCW' => by
        obtain ⟨F, hF⟩ := hCW W hW hCW'
        refine mem_of_superset ((Filter.biInter_finset_mem F).2 fun i _ => ?_) hF
        exact Ultrafilter.mem_map.2 (mem_of_superset (hj𝒰 i) fun z hz =>
          subset_closure (hVG i (j i) (subset_closure hz.2)))
    have hz : (𝒰 : Filter (K × X)) ≤ 𝓝 (p, q) := by
      rw [nhds_prod_eq]
      rw [Ultrafilter.coe_map] at hp hq
      exact le_prod.2 ⟨hp, hq⟩
    refine ⟨(p, q), mem_iInter₂.2 fun i n => hRcl i n ?_, hz⟩
    exact mem_closure_of_ultrafilter hz (h𝒰 i (n + 1))
  -- Step 4: `M` is compact and has the finite intersections of the `R i n` as a base.
  have hMc : IsCompact M := isCompact_iff_ultrafilter_le_nhds'.2 fun 𝒰 hM =>
    key 𝒰 fun i n => mem_of_superset hM (iInter_subset_of_subset i (iInter_subset _ n))
  let RF : Finset (ι × ℕ) → Set (K × X) := fun F => ⋂ a ∈ F, R a.1 a.2
  have hfin : ∀ O : Set (K × X), IsOpen O → M ⊆ O → ∃ F, RF F ⊆ O := by
    intro O hO hMO
    by_contra! hne
    let f : Finset (ι × ℕ) → Filter (K × X) := fun F => 𝓟 (RF F \ O)
    have hd : Directed (· ≥ ·) f := by
      apply Antitone.directed_ge
      intro F F' hFF'
      exact principal_mono.2 (sdiff_subset_sdiff_left (biInter_subset_biInter_left hFF'))
    have : NeBot (⨅ F, f F) :=
      iInf_neBot_of_directed' hd fun F => principal_neBot_iff.2 (sdiff_nonempty.2 (hne F))
    let 𝒰 := Ultrafilter.of (⨅ F, f F)
    have hmem : ∀ F, RF F \ O ∈ 𝒰 := fun F =>
      Ultrafilter.of_le (⨅ F, f F) (mem_iInf_of_mem F (mem_principal_self _))
    obtain ⟨z, hzM, hz⟩ := key 𝒰 fun i n =>
      mem_of_superset (hmem {(i, n)}) fun w hw => by simpa [RF] using hw.1
    have h1 : O ∈ 𝒰 := hz (hO.mem_nhds (hMO hzM))
    have h2 : Oᶜ ∈ 𝒰 := mem_of_superset (hmem ∅) fun w hw => hw.2
    exact Ultrafilter.compl_notMem_iff.2 h1 h2
  -- Step 5: project to `X`.
  refine ⟨Prod.snd '' M, hMc.image continuous_snd, fun k hk =>
    ⟨(⟨k, hk⟩, k), mem_iInter₂.2 fun i n => (hRgood i n).2 ⟨⟨k, hk⟩, rfl⟩, rfl⟩,
    fun F => Prod.snd '' RF F, fun F => ⟨isOpenMap_snd _
      (isOpen_biInter_finset fun a _ => (hRgood a.1 a.2).1),
      image_mono (subset_iInter₂ fun a _ =>
        iInter_subset_of_subset a.1 (iInter_subset _ a.2))⟩, ?_⟩
  intro W hW hLW
  obtain ⟨F, hF⟩ := hfin (Prod.snd ⁻¹' W) (hW.preimage continuous_snd)
    fun z hz => hLW ⟨z, hz, rfl⟩
  exact ⟨F, image_subset_iff.2 hF⟩

/-- `#(Finset (ι × ℕ)) ≤ κ` for every infinite `κ ≥ #ι`. -/
theorem mk_finset_prod_nat_le {ι : Type} {κ : Cardinal.{0}} (hι : #ι ≤ κ) (hκ : ℵ₀ ≤ κ) :
    #(Finset (ι × ℕ)) ≤ κ := by
  classical
  calc #(Finset (ι × ℕ)) ≤ #(List (ι × ℕ)) :=
        mk_le_of_surjective (f := List.toFinset) fun s => ⟨s.toList, Finset.toList_toFinset s⟩
    _ ≤ max ℵ₀ #(ι × ℕ) := mk_list_le_max _
    _ ≤ κ := by
      refine max_le hκ ?_
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' hι hκ).trans (mul_eq_self hκ).le

/-- García-Máynez's question (Pearl A20) has a positive answer: in a regular space of pluming
degree at most `κ`, every compact set lies in a compact set with a neighbourhood base of
cardinality at most `κ`. -/
theorem proved : PearlTopologyProceedings1.PearlA20PlumingDegreeCompactNeighborhoodBase := by
  intro X _ κ hreg _ hκ hpl K hK
  obtain ⟨ι, 𝒢, hι, h𝒢, hpl⟩ := hpl
  obtain ⟨L, hL, hKL, B, hB, hBW⟩ := exists_compact_nhds_base 𝒢 h𝒢 hpl hK
  refine ⟨L, hL, hKL, range B, mk_range_le.trans (mk_finset_prod_nat_le hι hκ), ?_, ?_⟩
  · rintro _ ⟨F, rfl⟩
    exact hB F
  · intro W hW hLW
    obtain ⟨F, hF⟩ := hBW W hW hLW
    exact ⟨B F, ⟨F, rfl⟩, hF⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3784
