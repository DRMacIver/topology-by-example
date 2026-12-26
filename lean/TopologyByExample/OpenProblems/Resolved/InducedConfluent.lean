/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Tactic

/-!
# Confluence of the induced map on closed sets implies confluence on continua

Let `f : X → Y` be a map of metric continua such that the induced map `2^f` of the hyperspaces of
closed sets is confluent. Then `f` is confluent. Suppose that the induced map `C(f)` of the
hyperspaces of subcontinua is not confluent. Then the preimage of some continuum `𝒬` of subcontinua
is the union of two disjoint closed sets `𝒜` and `ℬ` such that some element of `𝒬` is not the
image of an element of `𝒜`. The pairs `(x, Q)` with `Q ∈ 𝒬` and `f x ∈ Q` are divided into those
with `x ∈ K`, `f(K) = Q` for some `K ∈ 𝒜`, and those for which this holds with `ℬ`. This gives a
partition of the preimage of `𝒬` under `2^f`, which contradicts the confluence of `2^f`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.InducedConfluent

open Hyperspaces

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X]
  [CompactSpace Y] [T2Space Y] {f : X → Y} {f2 : VietorisHyperspace X → VietorisHyperspace Y}
  {fC : SubcontinuumHyperspace X → SubcontinuumHyperspace Y}

private def single (x : X) : SubcontinuumHyperspace X :=
  ⟨⟨{x}, isClosed_singleton, singleton_nonempty x⟩, isConnected_singleton⟩

omit [CompactSpace X] [T2Space X] in
/-- The union of a connected set of closed sets, one of which is connected, is connected. -/
private theorem isPreconnected_union {C : Set (VietorisHyperspace X)} (hC : IsPreconnected C)
    (h : ∃ L ∈ C, IsPreconnected L.val) : IsPreconnected (⋃ L ∈ C, L.val) := by
  let : TopologicalSpace (Set X) := TopologicalSpace.vietoris X
  refine TopologicalSpace.vietoris.isPreconnected_biUnion hC (Continuous.continuousOn ?_) h
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact isOpen_subset hU
  · exact isOpen_meets hU

omit [CompactSpace X] in
private theorem lift_point (hf : Continuous f) (hf2 : ∀ K, (f2 K).val = f '' K.val)
    (h : IsConfluentMap f2) {x : X} {Q : SubcontinuumHyperspace Y} (hx : f x ∈ Q.val.val) :
    ∃ K : SubcontinuumHyperspace X, x ∈ K.val.val ∧ f '' K.val.val = Q.val.val := by
  have h1 := isConnected_between (K := single (f x)) (D := Q) (singleton_subset_iff.2 hx)
  set 𝒬 := {M : SubcontinuumHyperspace Y | (single (f x)).val.val ⊆ M.val.val ∧
    M.val.val ⊆ Q.val.val}
  have h2 : IsConnected (Subtype.val '' 𝒬 : Set (VietorisHyperspace Y)) :=
    h1.image _ continuous_subtypeVal.continuousOn
  have h2' := h2.closure
  have hsub : closure (Subtype.val '' 𝒬 : Set (VietorisHyperspace Y)) ⊆
      {M : VietorisHyperspace Y | M.val ⊆ Q.val.val} := by
    refine closure_minimal ?_ (isClosed_subset Q.val.property.1)
    rintro _ ⟨M, hM, rfl⟩; exact hM.2
  have hxQ : f2 (single x).val = (single (f x)).val :=
    Subtype.ext ((hf2 _).trans image_singleton)
  have hxQ' : f2 (single x).val ∈ closure (Subtype.val '' 𝒬 : Set (VietorisHyperspace Y)) := by
    rw [hxQ]
    exact subset_closure ⟨_, ⟨Subset.rfl, singleton_subset_iff.2 hx⟩, rfl⟩
  obtain ⟨C, hC, hxC, hCc, hCQ⟩ := h.2.2 _ isClosed_closure.isCompact h2' h2'.nonempty
    (single x).val hxQ'
  obtain ⟨L, hL, hLQ⟩ : Q.val ∈ f2 '' C :=
    hCQ ▸ subset_closure ⟨Q, ⟨singleton_subset_iff.2 hx, Subset.rfl⟩, rfl⟩
  have h3 := isPreconnected_union hCc.isPreconnected ⟨_, hxC, isPreconnected_singleton⟩
  have h4 : x ∈ ⋃ L ∈ C, L.val := mem_biUnion hxC rfl
  have h5 : closure (⋃ L ∈ C, L.val) ⊆ f ⁻¹' Q.val.val := by
    refine closure_minimal (iUnion₂_subset fun M hM ↦ ?_) (Q.val.property.1.preimage hf)
    rw [← image_subset_iff, ← hf2]
    exact hsub (hC hM)
  refine ⟨⟨⟨closure (⋃ L ∈ C, L.val), isClosed_closure, x, subset_closure h4⟩,
    ⟨x, subset_closure h4⟩, h3.closure⟩, subset_closure h4, ?_⟩
  refine (image_subset_iff.2 h5).antisymm ?_
  rw [← hLQ, hf2]
  exact image_mono ((subset_biUnion_of_mem (u := fun L : VietorisHyperspace X ↦ L.val) hL).trans
    subset_closure)

omit [CompactSpace Y] [T2Space Y] in
/-- The pairs `(x, f(K))` with `x ∈ K ∈ 𝒜` form a closed set. -/
private theorem isClosed_pairs (hf : Continuous f) (hf2 : ∀ K, (f2 K).val = f '' K.val)
    {𝒜 : Set (SubcontinuumHyperspace X)} [T2Space (VietorisHyperspace Y)] (h𝒜 : IsClosed 𝒜) :
    IsClosed {p : X × VietorisHyperspace Y | ∃ K ∈ 𝒜, p.1 ∈ K.val.val ∧ f2 K.val = p.2} := by
  have h1 : IsClosed {p : X × SubcontinuumHyperspace X | p.2 ∈ 𝒜 ∧ p.1 ∈ p.2.val.val} :=
    (h𝒜.preimage continuous_snd).inter (isClosed_mem.preimage
      (f := fun p : X × SubcontinuumHyperspace X ↦ (p.1, p.2.val))
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))
  have h2 : Continuous fun p : X × SubcontinuumHyperspace X ↦ (p.1, f2 p.2.val) :=
    continuous_fst.prodMk ((continuous_of_image hf hf2).comp
      (continuous_subtypeVal.comp continuous_snd))
  convert! (h1.isCompact.image h2).isClosed using 1
  ext ⟨x, Q⟩
  constructor
  · rintro ⟨K, hK, hx, h⟩
    exact ⟨(x, K), ⟨hK, hx⟩, Prod.ext rfl h⟩
  · rintro ⟨⟨x', K⟩, ⟨hK, hx⟩, h⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    exact ⟨K, hK, hx, rfl⟩

private theorem confluent (hf : Continuous f) (hf2 : ∀ K, (f2 K).val = f '' K.val)
    (hfC : ∀ K, (fC K).val.val = f '' K.val.val) (h : IsConfluentMap f2)
    (hsurj : Function.Surjective f) : IsConfluentMap fC := by
  have hval (K : SubcontinuumHyperspace X) : f2 K.val = (fC K).val :=
    Subtype.ext ((hf2 _).trans (hfC _).symm)
  have hcC : Continuous fC := by
    refine isClosedEmbedding_val.isInducing.continuous_iff.2 ?_
    have : Subtype.val ∘ fC = f2 ∘ Subtype.val := funext fun K ↦ (hval K).symm
    rw [this]
    exact (continuous_of_image hf hf2).comp continuous_subtypeVal
  have hlift {x : X} {Q : SubcontinuumHyperspace Y} (hx : f x ∈ Q.val.val) :
      ∃ K : SubcontinuumHyperspace X, x ∈ K.val.val ∧ fC K = Q := by
    obtain ⟨K, h1, h2⟩ := lift_point hf hf2 h hx
    exact ⟨K, h1, Subtype.ext (Subtype.ext ((hfC K).trans h2))⟩
  refine ⟨hcC, fun Q ↦ ?_, fun 𝒬 h𝒬 h𝒬c h𝒬n K₀ hK₀ ↦ ?_⟩
  · obtain ⟨y, hy⟩ := Q.val.property.2
    obtain ⟨x, rfl⟩ := hsurj y
    obtain ⟨K, -, hK⟩ := hlift hy
    exact ⟨K, hK⟩
  set 𝓗 := fC ⁻¹' 𝒬
  have h𝓗 : IsClosed 𝓗 := h𝒬.isClosed.preimage hcC
  have : CompactSpace 𝓗 := isCompact_iff_compactSpace.1 h𝓗.isCompact
  refine ⟨connectedComponentIn 𝓗 K₀, connectedComponentIn_subset _ _,
    mem_connectedComponentIn hK₀, isConnected_connectedComponentIn_iff.2 hK₀, ?_⟩
  refine (image_subset_iff.2 (connectedComponentIn_subset _ _)).antisymm fun Q' hQ' ↦ ?_
  by_contra hcon
  -- a clopen set which contains the component and no preimage of `Q'`
  obtain ⟨S, hS, hKS, hSQ⟩ : ∃ S : Set 𝓗, IsClopen S ∧ (⟨K₀, hK₀⟩ : 𝓗) ∈ S ∧
      ∀ K ∈ S, fC K.val ≠ Q' := by
    have h1 : IsClosed {K : 𝓗 | fC K.val = Q'} :=
      isClosed_eq (hcC.comp continuous_subtypeVal) continuous_const
    have : Nonempty {s : Set 𝓗 // IsClopen s ∧ (⟨K₀, hK₀⟩ : 𝓗) ∈ s} :=
      ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
    have h2 := h1.isCompact.elim_directed_family_closed
      (fun s : {s : Set 𝓗 // IsClopen s ∧ (⟨K₀, hK₀⟩ : 𝓗) ∈ s} ↦ s.val)
      (fun s ↦ s.property.1.isClosed) (by
        rw [← connectedComponent_eq_iInter_isClopen]
        refine disjoint_left.2 fun K hK hK' ↦ hcon ⟨K.val, ?_, hK⟩
        rw [connectedComponentIn_eq_image hK₀]
        exact ⟨K, hK', rfl⟩) (fun s t ↦ ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1,
          s.property.2, t.property.2⟩, inter_subset_left, inter_subset_right⟩)
    obtain ⟨s, hs⟩ := h2
    exact ⟨s.val, s.property.1, s.property.2, fun K hK hK' ↦
      disjoint_left.1 hs hK' hK⟩
  let 𝒜 : Set (SubcontinuumHyperspace X) := Subtype.val '' S
  let ℬ : Set (SubcontinuumHyperspace X) := Subtype.val '' Sᶜ
  have h𝒜 : IsClosed 𝒜 := h𝓗.isClosedEmbedding_subtypeVal.isClosedMap _ hS.isClosed
  have hℬ : IsClosed ℬ := h𝓗.isClosedEmbedding_subtypeVal.isClosedMap _ hS.compl.isClosed
  have hd : Disjoint 𝒜 ℬ :=
    (disjoint_image_iff Subtype.val_injective).2 disjoint_compl_right
  have hcov : ∀ K ∈ 𝓗, K ∈ 𝒜 ∪ ℬ := fun K hK ↦ by
    by_cases hKS : (⟨K, hK⟩ : 𝓗) ∈ S
    · exact Or.inl ⟨_, hKS, rfl⟩
    · exact Or.inr ⟨_, hKS, rfl⟩
  have h𝒜𝓗 : 𝒜 ⊆ 𝓗 := by rintro _ ⟨K, -, rfl⟩; exact K.property
  let EA := {p : X × VietorisHyperspace Y | ∃ K ∈ 𝒜, p.1 ∈ K.val.val ∧ f2 K.val = p.2}
  let EB := {p : X × VietorisHyperspace Y | ∃ K ∈ ℬ, p.1 ∈ K.val.val ∧ f2 K.val = p.2}
  have hEA : IsClosed EA := isClosed_pairs hf hf2 h𝒜
  have hEB : IsClosed EB := isClosed_pairs hf hf2 hℬ
  have hE : Disjoint EA EB := by
    refine disjoint_left.2 ?_
    rintro ⟨x, Q⟩ ⟨K, hK, hxK, hKQ⟩ ⟨K', hK', hxK', hKQ'⟩
    simp only at hxK hKQ hxK' hKQ'
    let D : SubcontinuumHyperspace X := ⟨⟨K.val.val ∪ K'.val.val,
      K.val.property.1.union K'.val.property.1, x, Or.inl hxK⟩,
      K.property.union ⟨x, hxK, hxK'⟩ K'.property⟩
    have h1 : f '' K.val.val = Q.val := by rw [← hf2, hKQ]
    have h2 : f '' K'.val.val = Q.val := by rw [← hf2, hKQ']
    have h3 : (fC K).val.val = Q.val := (hfC K).trans h1
    have hbet (N : SubcontinuumHyperspace X) (hN : f '' N.val.val = Q.val)
        (M : SubcontinuumHyperspace X) (hM : N.val.val ⊆ M.val.val)
        (hMD : M.val.val ⊆ D.val.val) : M ∈ 𝓗 := by
      have h4 : fC M = fC K := by
        refine Subtype.ext (Subtype.ext ((hfC M).trans (Subset.antisymm ?_ ?_)))
        · rw [h3]
          refine (image_mono hMD).trans ?_
          change f '' (K.val.val ∪ K'.val.val) ⊆ _
          rw [image_union, h1, h2, union_self]
        · rw [h3, ← hN]; exact image_mono hM
      change fC M ∈ 𝒬
      rw [h4]; exact h𝒜𝓗 hK
    have hDA : D ∈ 𝒜 := mem_of_between h𝒜 hℬ hd subset_union_left
      (fun M h1' h2' ↦ hcov M (hbet K h1 M h1' h2')) hK
    have hDB : D ∈ ℬ := mem_of_between hℬ h𝒜 hd.symm subset_union_right
      (fun M h1' h2' ↦ (hcov M (hbet K' h2 M h1' h2')).symm) hK'
    exact disjoint_left.1 hd hDA hDB
  have hc2 : Continuous f2 := h.1
  let GA : Set (VietorisHyperspace X) := {L | ∀ x ∈ L.val, (x, f2 L) ∈ EA}
  let GB : Set (VietorisHyperspace X) := {L | ∃ x ∈ L.val, (x, f2 L) ∈ EB}
  have hGA : IsClosed GA := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro L hL
    simp only [GA, mem_compl_iff, mem_ofPred_eq, not_forall] at hL
    obtain ⟨x, hx, hxE⟩ := hL
    obtain ⟨U, W, hU, hW, hxU, hLW, hUW⟩ := isOpen_prod_iff.1 hEA.isOpen_compl x (f2 L) hxE
    refine ⟨{L | (L.val ∩ U).Nonempty} ∩ f2 ⁻¹' W, ?_, (isOpen_meets hU).inter (hW.preimage hc2),
      ⟨x, hx, hxU⟩, hLW⟩
    rintro L' ⟨⟨y, hy, hyU⟩, hL'⟩ h1
    exact hUW (mk_mem_prod hyU hL') (h1 y hy)
  have hGB : IsClosed GB := by
    have h1 : IsClosed {p : X × VietorisHyperspace X | p.1 ∈ p.2.val ∧ (p.1, f2 p.2) ∈ EB} :=
      isClosed_mem.inter (hEB.preimage (continuous_fst.prodMk (hc2.comp continuous_snd)))
    convert! isClosedMap_snd_of_compactSpace _ h1 using 1
    ext L
    constructor
    · rintro ⟨x, hx, hx'⟩; exact ⟨(x, L), ⟨hx, hx'⟩, rfl⟩
    · rintro ⟨⟨x, L'⟩, ⟨hx, hx'⟩, rfl⟩; exact ⟨x, hx, hx'⟩
  have h𝒬' : IsConnected (Subtype.val '' 𝒬 : Set (VietorisHyperspace Y)) :=
    h𝒬c.image _ continuous_subtypeVal.continuousOn
  obtain ⟨C, hC, hKC, hCc, hCQ⟩ := h.2.2 (Subtype.val '' 𝒬)
    (h𝒬.image continuous_subtypeVal) h𝒬' h𝒬'.nonempty K₀.val ⟨fC K₀, hK₀, (hval K₀).symm⟩
  have hCcov : ∀ L ∈ C, ∀ x ∈ L.val, (x, f2 L) ∈ EA ∪ EB := by
    intro L hL x hx
    obtain ⟨Q, hQ, hQL⟩ := hC hL
    have h1 : f x ∈ Q.val.val := by
      rw [hQL, hf2]; exact mem_image_of_mem _ hx
    obtain ⟨K, hxK, hK⟩ := hlift h1
    have h2 : f2 K.val = f2 L := by rw [hval, hK, hQL]
    have h3 : K ∈ 𝓗 := by change fC K ∈ 𝒬; rw [hK]; exact hQ
    exact (hcov K h3).imp (fun h ↦ ⟨K, h, hxK, h2⟩) fun h ↦ ⟨K, h, hxK, h2⟩
  have hCA : C ⊆ GA := by
    by_contra hne
    obtain ⟨L, hL, hLA⟩ := not_subset.1 hne
    obtain ⟨M, hM, hMA, x, hx, hxE⟩ := isPreconnected_closed_iff.1 hCc.isPreconnected GA GB hGA hGB
      (fun L hL ↦ by
        by_cases h1 : L ∈ GA
        · exact Or.inl h1
        · simp only [GA, mem_ofPred_eq, not_forall] at h1
          obtain ⟨x, hx, hxE⟩ := h1
          exact Or.inr ⟨x, hx, (hCcov L hL x hx).resolve_left hxE⟩)
      ⟨K₀.val, hKC, fun x hx ↦ ⟨K₀, ⟨_, hKS, rfl⟩, hx, rfl⟩⟩ ⟨L, hL, by
        simp only [GA, mem_ofPred_eq, not_forall] at hLA
        obtain ⟨x, hx, hxE⟩ := hLA
        exact ⟨x, hx, (hCcov L hL x hx).resolve_left hxE⟩⟩
    exact disjoint_left.1 hE (hMA x hx) hxE
  obtain ⟨L, hL, hLQ⟩ : Q'.val ∈ f2 '' C := hCQ ▸ ⟨Q', hQ', rfl⟩
  obtain ⟨x, hx⟩ := L.property.2
  obtain ⟨K, ⟨K', hK', rfl⟩, -, h2⟩ := hCA hL x hx
  refine hSQ K' hK' (Subtype.ext ?_)
  rw [← hval]
  exact h2.trans hLQ

/-- **TBE-OP-4474.** If the map induced by `f` on the hyperspaces of closed sets is confluent, then
so is the map induced on the hyperspaces of subcontinua. -/
public theorem op4474 :
    PearlTopologyProceedings1.PearlP44VietorisConfluentImpliesSubcontinuum := by
  rintro X Y _ _ f f2 fC ⟨⟨-, hX1, -, hX2⟩, -⟩ ⟨⟨-, hY1, -, hY2⟩, -⟩ hf hs hf2 hfC h
  exact confluent hf hf2 hfC h hs

end TopologyByExample.OpenProblems.Resolved.InducedConfluent
