/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSplit.Basic
public import TopologyByExample.Spaces.RigidSplit.Swaps
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Regular
import TopologyByExample.Spaces.RigidSplit.Measure
import TopologyByExample.Spaces.RigidSplit.Moves
import TopologyByExample.Spaces.RigidSplit.Translation
import TopologyByExample.Theorems.HomeomorphismPieces.CompactOpenSets

/-!
# The group of sequences with a rigid subgroup doubled, without one point

We take the group of sequences of integers modulo two with the points of a rigid subgroup doubled
and remove one point. No homeomorphism of this space maps a compact open set onto a proper subset of
itself, by the results on the measure of images under continuous injections. So the homeomorphism
group is a topological group in the compact-open topology. The space is not compact, not connected
and not discrete, and every pair of different points can be moved to every other such pair by a
homeomorphism.

There are homeomorphisms of infinite order and homeomorphisms without fixed points. On some open
set every homeomorphism adds a constant to the projection, so it maps the two points over a sequence
to two points over one sequence. Hence a countable dense set that contains only one of the two
points over every sequence is not equivalent to one that contains both of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RigidSplit

open RigidGroup FanSwap

/-- The space without the base point. -/
abbrev Punctured : Type := {x : Split // x ≠ base}

namespace Punctured

theorem isOpen_punctured : IsOpen {x : Split | x ≠ base} := isOpen_ne

theorem isOpenEmbedding : IsOpenEmbedding (Subtype.val : Punctured → Split) :=
  isOpen_punctured.isOpenEmbedding_subtypeVal

instance : LocallyCompactSpace Punctured := isOpenEmbedding.locallyCompactSpace

instance : ZeroDimensionalSpace Punctured := inferInstance

/-- A homeomorphism of the punctured space is the restriction of a map that is continuous and
injective outside the base point. -/
private theorem exists_extension (h : Punctured ≃ₜ Punctured) : ∃ u : Split → Split,
    (∀ x : Punctured, u x = h x) ∧ ContinuousOn u {base}ᶜ ∧ InjOn u {base}ᶜ := by
  classical
  let u (x : Split) : Split := if hx : x ≠ base then h ⟨x, hx⟩ else x
  have hu (x : Punctured) : u x = h x := dite_eq_left x.property
  refine ⟨u, hu, fun x hx ↦ ContinuousAt.continuousWithinAt ?_, fun x hx y hy hxy ↦ ?_⟩
  · have h1 := isOpenEmbedding.continuousAt_iff (g := u) (x := ⟨x, hx⟩)
    refine h1.1 ?_
    rw [show u ∘ Subtype.val = Subtype.val ∘ h from funext hu]
    exact (continuous_subtypeVal.comp h.continuous).continuousAt
  · have h1 := hu ⟨x, hx⟩
    have h2 := hu ⟨y, hy⟩
    exact congrArg Subtype.val (h.injective (Subtype.ext (h1.symm.trans (hxy.trans h2))))

/-- No homeomorphism maps a compact open set onto a proper subset of itself. -/
theorem image_eq (C : Set Punctured) (hC : IsCompact C) (hCo : IsOpen C)
    (h : Punctured ≃ₜ Punctured) (hh : h '' C ⊆ C) : h '' C = C := by
  obtain ⟨u, hu, hc, hi⟩ := exists_extension h
  have hD : IsClopen (Subtype.val '' C : Set Split) :=
    ⟨(hC.image continuous_subtypeVal).isClosed, isOpenEmbedding.isOpenMap C hCo⟩
  have hsub : (Subtype.val '' C : Set Split) ⊆ {base}ᶜ := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have him : u '' (Subtype.val '' C) = Subtype.val '' (h '' C) := by
    rw [image_image, image_image]
    exact image_congr fun x _ ↦ hu x
  have h1 : u '' (Subtype.val '' C) = Subtype.val '' C :=
    RigidSplit.image_eq hD (hc.mono hsub) (hi.mono hsub) (him ▸ image_mono hh)
  exact Subtype.val_injective.image_injective (him.symm.trans h1)

/-- The homeomorphism group is a topological group in the compact-open topology. -/
theorem compactOpen : CompactOpenHomeoGroup Punctured := compactOpenHomeoGroup image_eq

/-- The space is not compact. -/
theorem not_compactSpace : ¬CompactSpace Punctured := by
  intro h
  have h1 : IsClosed {x : Split | x ≠ base} := (isCompact_iff_compactSpace.2 h).isClosed
  have h2 : base ∈ closure {base}ᶜ := mem_closure_iff_nhdsWithin_neBot.2 (neBot base)
  exact h1.closure_subset h2 rfl

private theorem exists_pair : ∃ p q : Punctured, p ≠ q := by
  have hinf : (univ : Set Split).Infinite := infinite_of_mem_nhds base univ_mem
  obtain ⟨p, -, hp⟩ := (hinf.sdiff (finite_singleton base)).nonempty
  obtain ⟨q, -, hq⟩ := (hinf.sdiff (toFinite {base, p})).nonempty
  exact ⟨⟨p, hp⟩, ⟨q, fun h ↦ hq (.inl h)⟩, fun h ↦ hq (.inr (congrArg Subtype.val h).symm)⟩

instance : Nonempty Punctured := exists_pair.nonempty

/-- The space is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Punctured := by
  intro h
  obtain ⟨p, q, hpq⟩ := exists_pair
  obtain ⟨V, ⟨hV, hpV⟩, h1⟩ := (nhds_basis_isClopen p).mem_iff.1 (isOpen_ne.mem_nhds hpq)
  rcases isClopen_iff.1 hV with h2 | h2
  · exact (h2 ▸ hpV : p ∈ (∅ : Set Punctured))
  · exact h1 (h2 ▸ mem_univ q) rfl

/-- The space is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology Punctured := by
  intro h
  obtain ⟨p, -⟩ := exists_pair
  have h1 : IsOpen ({p.val} : Set Split) := by
    have := isOpenEmbedding.isOpenMap _ (isOpen_discrete ({p} : Set Punctured))
    rwa [image_singleton] at this
  have h2 : p.val ∈ closure {p.val}ᶜ := mem_closure_iff_nhdsWithin_neBot.2 (neBot p.val)
  exact h1.isClosed_compl.closure_subset h2 rfl

/-! ### Homeomorphisms -/

/-- The restriction of a homeomorphism that fixes the base point. -/
private noncomputable def restrict (h : Split ≃ₜ Split) (hb : h base = base) :
    Punctured ≃ₜ Punctured :=
  h.subtype fun _ ↦ not_congr
    ⟨fun h1 ↦ h1 ▸ hb, fun h1 ↦ h.injective (h1.trans hb.symm)⟩

private theorem swappable_split : Swappable Split := fun p q hpq U hU V hV ↦ by
  obtain ⟨h, h1, h2, -, h3⟩ := exists_swap_displaced hpq hU hV countable_empty
  exact ⟨h, h1, h2, fun x ↦ (h3 x).imp_right And.left⟩

/-- Two different points are interchanged by a homeomorphism that moves only points of given
neighbourhoods. -/
theorem swappable : Swappable Punctured := fun p q hpq U hU V hV ↦ by
  have hb (U : Set Punctured) : base ∉ Subtype.val '' U := fun ⟨x, _, hx⟩ ↦ x.property hx
  obtain ⟨h, h1, h2, h3⟩ := swappable_split p q (Subtype.coe_injective.ne hpq)
    _ (isOpenEmbedding.image_mem_nhds.2 hU) _ (isOpenEmbedding.image_mem_nhds.2 hV)
  have h4 : h base = base := (h3 base).resolve_right fun h ↦
    h.elim (fun h ↦ hb U h.1) fun h ↦ hb V h.1
  refine ⟨restrict h h4, Subtype.ext h1, Subtype.ext h2, fun x ↦ ?_⟩
  have h5 (W : Set Punctured) (y : Punctured) : y.val ∈ Subtype.val '' W ↔ y ∈ W :=
    Subtype.val_injective.mem_set_image
  exact (h3 x).imp Subtype.ext (Or.imp (And.imp (h5 U x).1 (h5 V (restrict h h4 x)).1)
    (And.imp (h5 V x).1 (h5 U (restrict h h4 x)).1))

/-- The space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace Punctured :=
  swappable.stronglyTwoHomogeneous

/-- The space is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneous : StronglyLocallyHomogeneousSpace Punctured :=
  swappable.stronglyLocallyHomogeneous

/-- The homeomorphism group is not periodic. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Punctured := by
  intro ht
  obtain ⟨h, h1, h2⟩ := exists_infiniteOrder base
  obtain ⟨n, hn, h3⟩ := ht.out (restrict h h1)
  obtain ⟨x, hx, h4⟩ := h2 n hn
  have h5 (m : ℕ) : (((restrict h h1)^[m] ⟨x, hx⟩ : Punctured) : Split) = h^[m] x := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [iterate_succ_apply', iterate_succ_apply', ← ih]
      rfl
  refine h4 ((h5 n).symm.trans ?_)
  rw [h3]
  rfl

/-- Some homeomorphism has no fixed points. -/
theorem not_fixedPoint : ¬HomeomorphismFixedPointProperty Punctured := by
  intro hf
  obtain ⟨g, hg, hg0, -⟩ := exists_mem_cylinder 0 0 (countable_singleton 0)
  obtain ⟨s, hs, hsp⟩ := exists_translate hg
  have add_zero_iff {x y : Seq} (h : x + y = x) : y = 0 := by
    rw [← add_add_cancel x y, h, add_self]
  have hsx (x : Split) : s x ≠ x := fun h ↦ hg0 (add_zero_iff ((hsp x).symm.trans (congrArg _ h)))
  obtain ⟨t, h1, h2, -, h3⟩ := exists_swap_displaced (hsx base) univ_mem univ_mem
    (countable_singleton g)
  have hF (x : Split) (hx : t (s x) = x) : x = base ∨ x = s base := by
    rcases h3 (s x) with h | ⟨-, h | h | ⟨a, ha, h⟩⟩
    · exact (hsx x (h.symm.trans hx)).elim
    · exact .inl (s.injective h)
    · exact .inr (by rw [← h, hs])
    · rw [hx, hsp, add_assoc] at h
      refine (ha ?_).elim
      have h4 := add_zero_iff h.symm
      rw [mem_singleton_iff, ← add_add_cancel g a, h4, add_zero]
  have hinf : (univ : Set Split).Infinite := infinite_of_mem_nhds base univ_mem
  obtain ⟨c, -, hc⟩ := (hinf.sdiff (toFinite {base, s base})).nonempty
  obtain ⟨H, h4, h5⟩ := swappable_split.exists_remove (F := s.trans t) (b := s base) (c := c)
    (o := base) ((congrArg t (hs base)).trans h2) (fun h ↦ hc (hF c h)) h1 (hsx base).symm
  obtain ⟨x, hx⟩ := hf.out (restrict H h4)
  obtain ⟨h6, h7⟩ := h5 x (congrArg Subtype.val hx)
  exact (hF x h6).elim x.property h7

/-! ### Countable dense sets -/

private theorem exists_dense : ∃ K : Set Seq, K.Countable ∧ (∀ t ∈ K, t ∈ G ∧ t ≠ 0) ∧
    ∀ (c : Seq) (k : ℕ), ∃ t ∈ K, ∀ i < k, t i = c i := by
  choose x hG h0 hx using fun l : List (ZMod 2) ↦
    exists_mem_cylinder (fun i ↦ l.getD i 0) l.length (countable_singleton 0)
  refine ⟨range x, countable_range x, ?_, fun c k ↦ ?_⟩
  · rintro _ ⟨l, rfl⟩
    exact ⟨hG l, h0 l⟩
  · refine ⟨_, mem_range_self (List.ofFn fun i : Fin k ↦ c i), fun i hi ↦ ?_⟩
    rw [hx _ i (by simpa using hi)]
    simp [hi]

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Punctured := by
  intro hX
  obtain ⟨K, hK, hKG, hKd⟩ := exists_dense
  let D₁ : Set Punctured := {x | proj x.val ∈ K ∧ side x.val = 0}
  let D₂ : Set Punctured := {x | proj x.val ∈ K}
  have hne {t : Seq} (ht : t ∈ K) (i : ZMod 2) : pt t i ≠ base := fun h ↦
    (hKG t ht).2 (congrArg proj h)
  have hc : D₂.Countable := by
    have h1 : ((fun t ↦ pt t 0) '' K ∪ (fun t ↦ pt t 1) '' K).Countable :=
      (hK.image _).union (hK.image _)
    refine (h1.preimage (Subtype.val_injective (p := fun x : Split ↦ x ≠ base))).mono
      fun x hx ↦ ?_
    exact (eq_pt x.val).imp (fun h ↦ ⟨_, hx, h.symm⟩) fun h ↦ ⟨_, hx, h.symm⟩
  have hd : Dense D₁ := by
    refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
    obtain ⟨c, k, h⟩ := exists_cylinder (isOpenEmbedding.image_mem_nhds.2 (hO.mem_nhds hx))
    obtain ⟨t, ht, htc⟩ := hKd c k
    obtain ⟨y, hy, hyt⟩ := h (show pt t 0 ∈ cylinder c k from htc)
    refine ⟨y, hy, ?_⟩
    change proj y.val ∈ K ∧ side y.val = 0
    rw [hyt]
    exact ⟨ht, side_pt (hKG t ht).1 0⟩
  have hsub : D₁ ⊆ D₂ := fun x hx ↦ hx.1
  obtain ⟨h, hh⟩ := hX.out D₁ D₂ (hc.mono hsub) hd hc (hd.mono hsub)
  obtain ⟨u, hu, huc, hui⟩ := exists_extension h
  have hC : cylinder (Pi.single 0 1) 1 ⊆ {base}ᶜ := by
    rintro q hq rfl
    have h1 : (0 : ZMod 2) = (Pi.single 0 1 : Seq) 0 := hq 0 one_pos
    rw [Pi.single_eq_same] at h1
    exact zero_ne_one h1
  obtain ⟨a, c, k, hsubC, ha⟩ := exists_translation (isClopen_cylinder (Pi.single 0 1) 1)
    ⟨pt (Pi.single 0 1) 0, fun _ _ ↦ rfl⟩ (huc.mono hC) (hui.mono hC)
  obtain ⟨t, ht, htc⟩ := hKd c k
  let p (i : ZMod 2) : Punctured := ⟨pt t i, hne ht i⟩
  have h1 (i : ZMod 2) : proj (h (p i)).val = t + a := by
    rw [← hu (p i)]
    exact ha _ htc
  have h2 : h (p 0) ∈ D₂ := hh ▸ mem_image_of_mem h ⟨ht, side_pt (hKG t ht).1 0⟩
  have h3 : h (p 1) ∈ h '' D₁ := by
    rw [hh]
    change proj _ ∈ K
    rw [h1, ← h1 0]
    exact h2
  have h4 : p 1 ∈ D₁ := h.injective.mem_set_image.1 h3
  exact one_ne_zero ((side_pt (hKG t ht).1 1).symm.trans h4.2)

/-! ### Countable bases -/

/-- Every point has a countable neighbourhood base. -/
theorem firstCountable : FirstCountableTopology Punctured := by
  have : FirstCountableTopology Split := ⟨fun p ↦ by
    obtain ⟨A, hA, -⟩ := exists_fan p
    have h1 : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) fun m ↦ insert p (⋃ n ≥ m, A n) :=
      ⟨fun U ↦ ⟨fun hU ↦ (hA.exists_subset hU).imp fun m hm ↦ ⟨trivial, hm⟩, fun ⟨m, _, hm⟩ ↦
        mem_of_superset ((hA.tail m).isOpen.mem_nhds (mem_insert _ _)) hm⟩⟩
    exact HasCountableBasis.isCountablyGenerated ⟨h1, to_countable _⟩⟩
  exact isOpenEmbedding.isEmbedding.firstCountableTopology

/-- The space is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Punctured := by
  classical
  intro hX
  let C : Set Split := cylinder (Pi.single 0 1) 1
  have hC : C ⊆ {base}ᶜ := by
    rintro q hq rfl
    have h1 : (0 : ZMod 2) = (Pi.single 0 1 : Seq) 0 := hq 0 one_pos
    rw [Pi.single_eq_same] at h1
    exact zero_ne_one h1
  have : MetrizableSpace C :=
    (IsEmbedding.inclusion (s := C) (t := {x | x ≠ base}) hC).metrizableSpace
  have : CompactSpace C :=
    isCompact_iff_compactSpace.1 (isClopen_cylinder (Pi.single 0 1) 1).isClosed.isCompact
  let := metrizableSpaceMetric C
  have : SecondCountableTopology C := inferInstance
  have : Countable (Clopens C) := Clopens.countable_iff_secondCountable.2 inferInstance
  let I := {t : G // (t : Seq) 0 = 1}
  let B (t : I) : Clopens C := ⟨{q | q.val.val.2 t.val = 1},
    isClopen_eq (f := fun q : C ↦ q.val.val.2 t.val) ((continuous_apply t.val).comp
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))) 1⟩
  have hB : Injective B := by
    intro s t hst
    by_contra hne
    have hst' : (s.val : Seq) ≠ t.val := fun h ↦ hne (Subtype.ext (Subtype.ext h))
    let p (i : ZMod 2) : C := ⟨pt s.val i, fun j hj ↦ by
      obtain rfl : j = 0 := by omega
      rw [Pi.single_eq_same]
      exact s.property⟩
    have h1 (i : ZMod 2) : p i ∈ B s ↔ i = 1 := by
      change (if _ then i else _) = 1 ↔ _
      rw [ite_eq_left rfl]
    have h2 (i : ZMod 2) : p i ∈ B t ↔ sigma ((s.val : Seq) + t.val) = 1 := by
      change (if _ then i else _) = 1 ↔ _
      rw [ite_eq_right hst']
    have h3 := (h1 1).2 rfl
    rw [hst, h2, ← h2 0, ← hst, h1] at h3
    exact zero_ne_one h3
  have h1 := hB.countable
  obtain ⟨x, hx, hxN, h0⟩ := exists_mem_cylinder (Pi.single 0 1) 1
    (countable_range fun t : I ↦ (t.val : Seq))
  refine hxN ⟨⟨⟨x, hx⟩, ?_⟩, rfl⟩
  have := h0 0 one_pos
  rwa [Pi.single_eq_same] at this

end Punctured

end TopologyByExample.RigidSplit
