/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# `σ`-discrete closed networks with point-finite open expansions

Call a family of closed sets *expandable* if it is discrete and its members can be enlarged to
open sets forming a point-finite family. A space with a network that is a countable union of
expandable families is subparacompact, submetacompact, metacompact and orthocompact, and it is a
`σ`-space when it is regular and `T₁`. The hypothesis passes to subspaces, so all these
properties hold hereditarily.

For metacompactness, each open set is a countable union of closed sets because the network is
`σ`-discrete and closed. The usual shrinking argument for perfect spaces then turns the
`σ`-point-finite open refinement given by the expansions into a point-finite one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ExpandableNetwork

/-- A discrete family of closed sets `N i` with a point-finite family of open sets `G i ⊇ N i`. -/
structure Expandable {Z I : Type*} [TopologicalSpace Z] (N G : I → Set Z) : Prop where
  /-- The small sets are closed. -/
  closed : ∀ i, IsClosed (N i)
  /-- The small sets form a discrete family. -/
  discrete : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧
    ∀ i j, (U ∩ N i).Nonempty → (U ∩ N j).Nonempty → i = j
  /-- The large sets are open. -/
  isOpen : ∀ i, IsOpen (G i)
  /-- The large sets contain the small ones. -/
  subset : ∀ i, N i ⊆ G i
  /-- The large sets form a point-finite family. -/
  finite : ∀ z, {i | z ∈ G i}.Finite

variable {Z Y I : Type*} [TopologicalSpace Z] [TopologicalSpace Y]

theorem Expandable.comap {N G : I → Set Z} (h : Expandable N G) {e : Y → Z}
    (he : Continuous e) : Expandable (fun i ↦ e ⁻¹' N i) (fun i ↦ e ⁻¹' G i) where
  closed i := (h.closed i).preimage he
  discrete y := by
    obtain ⟨U, hU, hy, hd⟩ := h.discrete (e y)
    refine ⟨e ⁻¹' U, hU.preimage he, hy, fun i j ↦ ?_⟩
    rintro ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    exact hd i j ⟨e a, ha, ha'⟩ ⟨e b, hb, hb'⟩
  isOpen i := (h.isOpen i).preimage he
  subset i := preimage_mono (h.subset i)
  finite y := h.finite (e y)

/-- Finite intersections of expandable families are expandable. -/
theorem Expandable.iInter {n : ℕ} {N G : Fin n → I → Set Z}
    (h : ∀ k, Expandable (N k) (G k)) :
    Expandable (fun a : Fin n → I ↦ ⋂ k, N k (a k)) (fun a ↦ ⋂ k, G k (a k)) where
  closed a := isClosed_iInter fun k ↦ (h k).closed _
  discrete z := by
    choose U hU hz hd using fun k ↦ (h k).discrete z
    refine ⟨⋂ k, U k, isOpen_iInter_of_finite hU, mem_iInter.2 hz, fun a b ↦ ?_⟩
    rintro ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
    funext k
    exact hd k _ _ ⟨x, mem_iInter.1 hx k, mem_iInter.1 hx' k⟩
      ⟨y, mem_iInter.1 hy k, mem_iInter.1 hy' k⟩
  isOpen a := isOpen_iInter_of_finite fun k ↦ (h k).isOpen _
  subset a := iInter_mono fun k ↦ (h k).subset _
  finite z := by
    refine (Set.Finite.pi fun k ↦ (h k).finite z).subset fun a ha ↦ ?_
    exact fun k _ ↦ mem_iInter.1 ha k

theorem Expandable.isClosed_biUnion {N G : I → Set Z} (h : Expandable N G) (J : Set I) :
    IsClosed (⋃ i ∈ J, N i) := by
  have hl : LocallyFinite N := fun z ↦ by
    obtain ⟨U, hU, hz, hd⟩ := h.discrete z
    refine ⟨U, hU.mem_nhds hz, Set.Subsingleton.finite fun i hi j hj ↦ hd i j ?_ ?_⟩
    · exact inter_comm (N i) U ▸ hi
    · exact inter_comm (N j) U ▸ hj
  rw [biUnion_eq_iUnion]
  exact (hl.comp_injective Subtype.val_injective).isClosed_iUnion fun i ↦ h.closed _

/-- The space has a network which is a countable union of expandable families. -/
def HasExpandableNetwork (Z : Type) [TopologicalSpace Z] : Prop :=
  ∃ (I : ℕ → Type) (N G : ∀ n, I n → Set Z), (∀ n, Expandable (N n) (G n)) ∧
    ∀ (z : Z) (U : Set Z), IsOpen U → z ∈ U → ∃ n i, z ∈ N n i ∧ N n i ⊆ U

/-- It is enough that finite intersections of members of countably many expandable families
form a network. -/
theorem hasExpandableNetwork_of_subbasic {Z : Type} [TopologicalSpace Z] {C I : Type} [Countable C]
    (N G : C → I → Set Z) (h : ∀ c, Expandable (N c) (G c))
    (hnet : ∀ (z : Z) (U : Set Z), IsOpen U → z ∈ U →
      ∃ (n : ℕ) (c : Fin n → C) (a : Fin n → I),
        z ∈ ⋂ k, N (c k) (a k) ∧ ⋂ k, N (c k) (a k) ⊆ U) : HasExpandableNetwork Z := by
  have : Nonempty (Σ n : ℕ, Fin n → C) := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨s, hs⟩ := exists_surjective_nat (Σ n : ℕ, Fin n → C)
  refine ⟨fun m ↦ Fin (s m).1 → I, fun m a ↦ ⋂ k, N ((s m).2 k) (a k),
    fun m a ↦ ⋂ k, G ((s m).2 k) (a k), fun m ↦ Expandable.iInter fun k ↦ h _,
    fun z U hU hz ↦ ?_⟩
  obtain ⟨n, c, a, hza, haU⟩ := hnet z U hU hz
  obtain ⟨m, hm⟩ := hs ⟨n, c⟩
  refine ⟨m, ?_⟩
  change ∃ a : Fin (s m).1 → I, z ∈ ⋂ k, N ((s m).2 k) (a k) ∧ ⋂ k, N ((s m).2 k) (a k) ⊆ U
  rw [hm]
  exact ⟨a, hza, haU⟩

section

variable {Z Y : Type} [TopologicalSpace Z] [TopologicalSpace Y]

theorem HasExpandableNetwork.comap (h : HasExpandableNetwork Z) {e : Y → Z} (he : IsInducing e) :
    HasExpandableNetwork Y := by
  obtain ⟨I, N, G, hN, hnet⟩ := h
  refine ⟨I, fun n i ↦ e ⁻¹' N n i, fun n i ↦ e ⁻¹' G n i, fun n ↦ (hN n).comap he.continuous,
    fun y U hU hy ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨n, i, hi, hiV⟩ := hnet (e y) V hV hy
  exact ⟨n, i, hi, preimage_mono hiV⟩

theorem HasExpandableNetwork.isSubparacompact (h : HasExpandableNetwork Z) :
    IsSubparacompact Z := by
  obtain ⟨I, N, G, hN, hnet⟩ := h
  intro 𝒰 h𝒰 hcov
  refine ⟨fun n ↦ {i : I n // ∃ U ∈ 𝒰, N n i ⊆ U}, fun n i ↦ N n i, fun n ↦ ⟨fun z ↦ ?_,
    fun i ↦ ⟨(hN n).closed _, i.property⟩⟩, ?_⟩
  · obtain ⟨U, hU, hz, hd⟩ := (hN n).discrete z
    exact ⟨U, hU, hz, fun i j hi hj ↦ Subtype.ext (hd i j hi hj)⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨U, hU, hzU⟩ := hcov.symm ▸ mem_univ z
    obtain ⟨n, i, hi, hiU⟩ := hnet z U (h𝒰 U hU) hzU
    exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨⟨i, U, hU, hiU⟩, hi⟩⟩

theorem HasExpandableNetwork.isSigmaSpace [RegularSpace Z] [T1Space Z]
    (h : HasExpandableNetwork Z) : IsSigmaSpace Z := by
  obtain ⟨I, N, G, hN, hnet⟩ := h
  refine ⟨inferInstance, inferInstance, fun n ↦ range (N n), fun n z ↦ ?_, fun U hU z hz ↦ ?_⟩
  · obtain ⟨U, hU, hz, hd⟩ := (hN n).discrete z
    refine ⟨U, hU.mem_nhds hz, Set.Subsingleton.finite ?_⟩
    rintro ⟨_, i, rfl⟩ hi ⟨_, j, rfl⟩ hj
    have hij : i = j := hd i j (inter_comm (N n i) U ▸ hi) (inter_comm (N n j) U ▸ hj)
    exact Subtype.ext (congrArg (N n) hij)
  · obtain ⟨n, i, hi, hiU⟩ := hnet z U hU hz
    exact ⟨n, _, ⟨i, rfl⟩, hi, hiU⟩

theorem HasExpandableNetwork.metacompactSpace (h : HasExpandableNetwork Z) :
    MetacompactSpace Z := by
  obtain ⟨I, N, G, hN, hnet⟩ := h
  refine ⟨fun 𝒰 h𝒰 hcov ↦ ?_⟩
  let ι : ℕ → Type := fun n ↦ {i : I n // ∃ U ∈ 𝒰, N n i ⊆ U}
  choose u hu hNu using fun (n : ℕ) (i : ι n) ↦ i.property
  let O : ∀ n, ι n → Set Z := fun n i ↦ G n i.val ∩ u n i
  have hO : ∀ n i, IsOpen (O n i) := fun n i ↦ ((hN n).isOpen _).inter (h𝒰 _ (hu n i))
  let W : ℕ → Set Z := fun n ↦ ⋃ i, O n i
  have hW : ∀ n, IsOpen (W n) := fun n ↦ isOpen_iUnion (hO n)
  have hWcov : ∀ z, ∃ n, z ∈ W n := fun z ↦ by
    obtain ⟨U, hU, hzU⟩ := hcov.symm ▸ mem_univ z
    obtain ⟨n, i, hi, hiU⟩ := hnet z U (h𝒰 U hU) hzU
    exact ⟨n, mem_iUnion.2 ⟨⟨i, U, hU, hiU⟩, (hN n).subset i hi, hNu n _ hi⟩⟩
  -- closed pieces of the sets `W n`
  let C : ℕ → ℕ → Set Z := fun n m ↦ ⋃ i ∈ {i | N m i ⊆ W n}, N m i
  have hC : ∀ n m, IsClosed (C n m) := fun n m ↦ (hN m).isClosed_biUnion _
  have hCW : ∀ n m, C n m ⊆ W n := fun n m ↦ iUnion₂_subset fun i hi ↦ hi
  have hWC : ∀ n, ∀ z ∈ W n, ∃ m, z ∈ C n m := fun n z hz ↦ by
    obtain ⟨m, i, hi, hiW⟩ := hnet z (W n) (hW n) hz
    exact ⟨m, mem_iUnion₂.2 ⟨i, hiW, hi⟩⟩
  let F : ℕ → Set Z := fun n ↦ ⋃ p ∈ Finset.range n ×ˢ Finset.range n, C p.1 p.2
  have hF : ∀ n, IsClosed (F n) := fun n ↦ isClosed_biUnion_finset fun p _ ↦ hC _ _
  let V : (Σ n, ι n) → Set Z := fun p ↦ O p.1 p.2 \ F p.1
  have hfin : ∀ z, {p | z ∈ V p}.Finite := fun z ↦ by
    obtain ⟨n, hn⟩ := hWcov z
    obtain ⟨m, hm⟩ := hWC n z hn
    have hsub : {p | z ∈ V p} ⊆
        ⋃ k ∈ Finset.range (max n m + 1), Sigma.mk k '' {i : ι k | z ∈ G k i.val} := by
      rintro ⟨k, i⟩ ⟨hO', hF'⟩
      refine mem_iUnion₂.2 ⟨k, ?_, i, hO'.1, rfl⟩
      by_contra hk
      rw [Finset.mem_range, not_lt] at hk
      refine hF' (mem_iUnion₂.2 ⟨(n, m), ?_, hm⟩)
      simp only [Finset.mem_product, Finset.mem_range]
      omega
    refine (Set.Finite.biUnion (Finset.finite_toSet _) fun k _ ↦ Set.Finite.image _ ?_).subset hsub
    exact ((hN k).finite z).preimage Subtype.val_injective.injOn
  refine ⟨range V, ?_, ?_, fun z ↦ ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hO _ _).sdiff (hF _)
  · refine eq_univ_of_forall fun z ↦ ?_
    have hex := hWcov z
    classical
    obtain ⟨i, hi⟩ := mem_iUnion.1 (Nat.find_spec hex)
    refine ⟨_, ⟨⟨Nat.find hex, i⟩, rfl⟩, hi, fun hz ↦ ?_⟩
    obtain ⟨p, hp, hpz⟩ := mem_iUnion₂.1 hz
    simp only [Finset.mem_product, Finset.mem_range] at hp
    exact Nat.find_min hex hp.1 (hCW _ _ hpz)
  · refine Set.Finite.of_finite_image (f := Subtype.val) (((hfin z).image V).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨_, p, rfl⟩, hp, rfl⟩
    exact ⟨p, hp, rfl⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨_, hu p.1 p.2, fun z hz ↦ hz.1.2⟩

theorem HasExpandableNetwork.isOrthocompact (h : HasExpandableNetwork Z) :
    TkachukCpOpenProblems.IsOrthocompact Z :=
  have := h.metacompactSpace
  orthocompact_of_metacompactSpace

theorem HasExpandableNetwork.isSubmetacompact (h : HasExpandableNetwork Z) :
    TkachukCpOpenProblems.IsSubmetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨V, hV, hVcov, hfin, href⟩ := h.metacompactSpace.pointFinite_refinement 𝒰 h𝒰 hcov
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun v hv ↦ ⟨hV v hv, href v hv⟩, hVcov⟩, fun z ↦ ⟨0, ?_⟩⟩
  refine ((hfin z).image Subtype.val).subset ?_
  rintro v ⟨hv, hz⟩
  exact ⟨⟨v, hv⟩, hz, rfl⟩

/-- The hypothesis is inherited by every subspace. -/
theorem HasExpandableNetwork.subtype (h : HasExpandableNetwork Z) (S : Set Z) :
    HasExpandableNetwork S :=
  h.comap IsInducing.subtypeVal

end

end TopologyByExample.OpenProblems.Resolved.ExpandableNetwork

end
