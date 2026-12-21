/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThreeTips
public import TopologyByExample.Theorems.PathPieces
import all TopologyByExample.Theorems.PathPieces
import TopologyByExample.Theorems.CountableTipPaths
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.OrderIntervals

/-!
# Paths in the three-point extension

The complement of the cocountable point is open and sequentially closed.
At each of the other two points a forbidden level separates that point
from any given original point in a suitable neighbourhood. Local
connectedness of the unit interval therefore keeps paths away from all
three points unless they are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.ThreeTips

variable {X : Type} [TopologicalSpace X] (f : X → ℝ)

private theorem open_none {U : Set X} (ho : IsOpen U) (hc : Uᶜ.Countable) :
    IsOpen (insert (tip f none) (old f '' U)) := by
  have he : old f ⁻¹' insert (tip f none) (old f '' U) = U := by
    ext x
    simp [mem_image, (old_injective f).eq_iff]
  rw [isOpen_iff, he]
  exact ⟨ho, fun _ ↦ hc, by simp [mem_image, (tip_injective f).eq_iff]⟩

private theorem isSeqClosed_compl_none [T2Space X] [SequentialSpace X] :
    IsSeqClosed ({tip f none}ᶜ : Set (Space f)) := by
  intro u z hu ht
  rintro (rfl : z = tip f none)
  have ho := open_none f isOpen_univ (by simp)
  have hev : ∀ᶠ n in atTop, u n ∈ range (old f) := by
    filter_upwards [ht.eventually (ho.eventually_mem (mem_insert _ _))] with n hn
    exact image_subset_range _ _ (hn.resolve_left (hu n))
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
  apply CountableTip.not_tendsto_old_tip v
  refine tendsto_nhds.mpr fun U h hU ↦ ?_
  have h' := open_none f h.1 (h.2 hU)
  filter_upwards [(ht.comp (tendsto_add_atTop_nat N)).eventually
    (h'.eventually_mem (mem_insert _ _))] with n hn
  change u (n + N) ∈ insert (tip f none) _ at hn
  rw [← hv n] at hn
  have hmem := hn.resolve_left (old_ne_tip f _ _)
  exact (show v n ∈ CountableTip.old ⁻¹' U from
    (old_injective f).mem_set_image.mp hmem)

private def tailSet (b : Bool) (r : ℝ) : Set (Space f) :=
  insert (tip f (some b)) (old f '' {x | r < f x ∧ f x ∉ levels b})

variable (hf : Continuous f)

include hf

private theorem open_tail (b : Bool) (r : ℝ) : IsOpen (tailSet f b r) := by
  have he : old f ⁻¹' tailSet f b r = f ⁻¹' (Ioi r ∩ (levels b)ᶜ) := by
    ext x
    simp [tailSet, mem_image, (old_injective f).eq_iff]
  rw [isOpen_iff, he]
  refine ⟨(isOpen_Ioi.inter (closed_levels b).isOpen_compl).preimage hf,
    by simp [tailSet, mem_image, (tip_injective f).eq_iff], ?_⟩
  intro c hc
  have : c = b := by simpa [tailSet, mem_image, (tip_injective f).eq_iff] using hc
  subst c
  exact ⟨r, fun x hx hn ↦ Or.inr ⟨x, ⟨hx, hn⟩, rfl⟩⟩

private theorem tail_connected (b : Bool) {K : Set (Space f)} (hk : IsPreconnected K)
    (ht : tip f (some b) ∈ K) (hs : K ⊆ tailSet f b 0) : K ⊆ {tip f (some b)} := by
  intro y hy
  rcases hs hy with he | ⟨x, hx, rfl⟩
  · exact he
  obtain ⟨s, hsb, hxs⟩ := above b (f x)
  let V := old f '' (f ⁻¹' Iio s)
  have hv : IsOpen V := (old_embedding f).isOpenMap _ (isOpen_Iio.preimage hf)
  have hcov : K ⊆ tailSet f b s ∪ V := by
    intro z hz
    rcases hs hz with he | ⟨w, hw, rfl⟩
    · exact Or.inl (Or.inl he)
    rcases lt_trichotomy (f w) s with h | h | h
    · exact Or.inr ⟨w, h, rfl⟩
    · exact (hw.2 (h.symm ▸ hsb)).elim
    · exact Or.inl (Or.inr ⟨w, ⟨h, hw.2⟩, rfl⟩)
  obtain ⟨z, _, hz, w, hw, rfl⟩ := hk _ _ (open_tail f hf b s) hv hcov
    ⟨_, ht, Or.inl rfl⟩ ⟨_, hy, x, hxs, rfl⟩
  rcases hz with he | ⟨v, hv, he⟩
  · exact (old_ne_tip f _ _ he).elim
  obtain rfl := old_injective f he
  exact (hv.1.not_ge (le_of_lt hw)).elim

variable [T2Space X] [SequentialSpace X]

/-- Each of the three tips forms a path component by itself. -/
theorem eq_of_joined_tip {i : Option Bool} {z : Space f} (h : Joined (tip f i) z) :
    z = tip f i := by
  cases i with
  | none =>
    by_contra hn
    exact (Joined.mem_of_isOpen_of_isSeqClosed isClosed_singleton.isOpen_compl
      (isSeqClosed_compl_none f) h.symm hn) rfl
  | some b =>
    obtain ⟨p⟩ := h
    have ho : IsOpen (p ⁻¹' {tip f (some b)}) := by
      apply isOpen_iff_forall_mem_open.mpr
      intro t ht
      have ht' : p t = tip f (some b) := ht
      have hw : p ⁻¹' tailSet f b 0 ∈ 𝓝 t :=
        ((open_tail f hf b 0).preimage p.continuous).mem_nhds (Or.inl ht')
      obtain ⟨V, hs, hv, htv, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (locallyConnectedSpace_of_orderTopology : LocallyConnectedSpace I) t _ hw
      have him := tail_connected f hf b (hc.isPreconnected.image p p.continuous.continuousOn)
        ⟨t, htv, ht'⟩ (image_subset_iff.mpr hs)
      exact ⟨V, image_subset_iff.mp him, hv, htv⟩
    have he := IsClopen.eq_univ ⟨isClosed_singleton.preimage p.continuous, ho⟩ ⟨0, p.source⟩
    have h1 : p 1 = tip f (some b) := (show (1 : I) ∈ p ⁻¹' {tip f (some b)}
      from he.symm ▸ mem_univ _)
    exact p.target.symm.trans h1

/-- The old copy is a union of path components. -/
theorem path_mem {z w : Space f} (h : Joined z w) :
    z ∈ range (old f) ↔ w ∈ range (old f) := by
  have forward {x y : Space f} (hxy : Joined x y) (hx : x ∈ range (old f)) :
      y ∈ range (old f) := by
    cases y with
    | inl a => exact mem_range_self a
    | inr i =>
      obtain ⟨a, ha⟩ := hx
      exact (old_ne_tip f a i (ha.trans (eq_of_joined_tip f hf hxy.symm))).elim
  exact ⟨forward h, forward h.symm⟩

/-- Higher homotopy groups vanish at each tip and are inherited at old points. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (Space f) := by
  constructor
  intro z n hn
  cases z with
  | inl x =>
    have : AsphericalSpace (range (old f)) :=
      asphericalSpace_of_homeomorph (old_embedding f).isEmbedding.toHomeomorph
    have hx : old f x ∈ range (old f) := mem_range_self _
    exact PathPieces.subsingleton_at hx (fun _ h ↦ (path_mem f hf h).mp hx) n hn
  | inr i =>
    have : AsphericalSpace ({tip f i} : Set (Space f)) := CWComplexes.subsingleton_aspherical
    exact PathPieces.subsingleton_at (mem_singleton (tip f i))
      (fun _ h ↦ eq_of_joined_tip f hf h) n hn

/-- Torsion-freeness of fundamental groups passes back to the original space. -/
theorem torsionFree [TorsionFreeFundamentalGroupSpace (Space f)] :
    TorsionFreeFundamentalGroupSpace X :=
  PathPieces.torsionFree (old_embedding f).isEmbedding (fun _ _ ↦ path_mem f hf)

end TopologyByExample.ThreeTips
