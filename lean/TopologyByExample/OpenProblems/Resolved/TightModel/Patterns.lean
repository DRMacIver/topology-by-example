/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.RefineMask
public import TopologyByExample.OpenProblems.Resolved.TightModel.Tag
import Mathlib.Data.Set.Finite.Range

/-!
# Reading a finite set of constraints on one branch

By coherence, a finite collection of nodes at the height of a
countable submodel can be obtained from any one node there using
a finite collection of shorter prefixes from the submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K : ZFSet.{u}}

/-- Bound finitely many sets of coordinates below the height of a submodel. -/
theorem bound_many (H : Model V θ K) (hp : p ∈ K) {S : Set ZFSet.{u}} (hf : S.Finite)
    {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ x ∈ S, ∃ β ∈ Model.height V K, ∀ i, R x i → i ∈ β) :
    ∃ β ∈ Model.height V K, ∀ x ∈ S, ∀ i, R x i → i ∈ β := by
  induction S, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.mem_inter.mpr ⟨H.omega_mem hp, omega_mem_aleph1In⟩, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨α, hα, ha⟩ := ih fun x hx ↦ h _ (.inr hx)
    obtain ⟨β, hβ, hb⟩ := h x (Set.mem_insert _ _)
    refine ⟨_, union_mem_of_isOrdinal (isOrdinal_aleph1In.mem H.height_mem) hα hβ, ?_⟩
    rintro y (rfl | hy) i hi
    · exact ZFSet.mem_union.mpr (.inr (hb _ hi))
    exact ZFSet.mem_union.mpr (.inl (ha _ hy i hi))

/-- All differences from the reading node occur below one common prefix height. -/
theorem differences (H : Model V θ K) (hp : p ∈ K)
    (hw : w ∈ b3FinSubsetsIn V (level B.T (Model.height V K)))
    (ht : t ∈ level B.T (Model.height V K)) :
    ∃ β ∈ Model.height V K, ∀ s ∈ w, ∀ i b, ZFSet.pair i b ∈ s →
      ZFSet.pair i b ∉ t → i ∈ β := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (level_mem B.tree H.height_mem)).mp hw
  obtain ⟨ht, hdt⟩ := ZFSet.mem_sep.mp ht
  let R (s i : ZFSet.{u}) := ∃ b, ZFSet.pair i b ∈ s ∧ ZFSet.pair i b ∉ t
  have hc (s) (h : s ∈ w) : ∃ β ∈ Model.height V K, ∀ i, R s i → i ∈ β := by
    obtain ⟨hs, hds⟩ := ZFSet.mem_sep.mp (hs h)
    have hd := Merging.coherent B.merging B.tree B.souslin s hs t ht (hds.trans hdt.symm)
    have h₀ (x) (hx : x ∈ s ∧ x ∉ t) : ∃ β ∈ Model.height V K,
        ∀ i, (∃ b, x = ZFSet.pair i b) → i ∈ β := by
      obtain ⟨i, hi, b, -, rfl⟩ := (bin_of_mem B.souslin hs).cases hx.1
      obtain ⟨β, hβ, h⟩ := above H (show i ∈ Model.height V K from hds ▸ hi)
      refine ⟨β, hβ, ?_⟩
      rintro j ⟨a, he⟩
      exact (ZFSet.pair_inj.mp he).1 ▸ h
    obtain ⟨β, hβ, hb⟩ := bound_many H hp hd (R := fun x i ↦ ∃ b, x = ZFSet.pair i b) h₀
    refine ⟨β, hβ, ?_⟩
    rintro i ⟨b, h₁, h₂⟩
    exact hb _ ⟨h₁, h₂⟩ i ⟨b, rfl⟩
  obtain ⟨β, hβ, hb⟩ := bound_many H hp hf (R := R) hc
  exact ⟨β, hβ, fun s hs i b ha hc ↦ hb s hs i ⟨b, ha, hc⟩⟩

/-- If the prefix covers the differing bits, substitution recovers the target. -/
theorem recover (hs : s ∈ B.T) (ht : t ∈ B.T) (hv : v ∈ B.T)
    (he : dom s = dom t) (hvs : v ⊆ s)
    (h : ∀ i b, ZFSet.pair i b ∈ s → ZFSet.pair i b ∉ t → i ∈ dom v) :
    s = replacePrefix v t := by
  have hd := (bin_of_mem B.souslin hv).dom_subset (bin_of_mem B.souslin hs) hvs
  have hvt : dom v ⊆ dom t := he ▸ hd
  have hy := B.shifted hv ht hvt
  have hs' := bin_of_mem B.souslin hs
  have hsub : s ⊆ replacePrefix v t := by
    intro x hx
    obtain ⟨i, _, b, -, rfl⟩ := hs'.cases hx
    apply (B.shift_bits ht).mpr
    by_cases hi : i ∈ dom v
    · exact .inl ((bin_of_mem B.souslin hv).mem_of_subset hs' hvs hi hx)
    exact .inr ⟨of_not_not fun hn ↦ hi (h i b hx hn), hi⟩
  exact TreePoset.eq_of_dom (TreePoset.tree_isFunction B.souslin hy) hsub
    (fun _ hx ↦ hx) (he.trans (B.shift_dom hv ht hvt).symm)

/-- Representation by a pattern with all its prefixes at a height β below δ. -/
theorem pattern (H : Model V θ K) (hp : B.poset.P ∈ K)
    (hw : w ∈ b3FinSubsetsIn V (level B.T (Model.height V K)))
    (ht : t ∈ level B.T (Model.height V K)) :
    ∃ u ∈ b3FinSubsetsIn V B.T, u ∈ K ∧ ∃ β ∈ Model.height V K,
      (∀ v ∈ u, dom v = β) ∧ w = B.targets u t := by
  obtain ⟨β, hβ, hdiff⟩ := B.differences H hp hw ht
  obtain ⟨hbk, hbo⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (level_mem B.tree H.height_mem)).mp hw
  obtain ⟨ht, hdt⟩ := ZFSet.mem_sep.mp ht
  have hle := (isOrdinal_aleph1In.mem H.height_mem).isTransitive _ hβ
  have hx (s : {s : ZFSet.{u} // s ∈ w}) : ∃ v ∈ B.T, dom v = β ∧ v ⊆ s.val := by
    obtain ⟨hst, hd⟩ := ZFSet.mem_sep.mp (hs s.property)
    exact TreePoset.exists_restrict B.souslin hst hbo (hd.symm ▸ hle)
  choose F hF hd hsub using hx
  let : Finite {s : ZFSet.{u} // s ∈ w} := hf
  have hfin : (Set.range F).Finite := Set.finite_range F
  obtain ⟨u, _, _, hu⟩ := CohenSymmetry.realise_finite (M := V) hfin
    (by rintro _ ⟨s, rfl⟩; exact trans B.tree (hF s))
  have hus : u ⊆ B.T := by
    intro v hv
    obtain ⟨s, rfl⟩ := (hu v).mp hv
    exact hF s
  have huf : Set.Finite {v | v ∈ u} := hfin.subset fun _ h ↦ (hu _).mp h
  have hud (v) (hv : v ∈ u) : dom v = β := by
    obtain ⟨s, rfl⟩ := (hu v).mp hv
    exact hd s
  have huk := H.finite_mem hp huf fun v hv ↦ B.node_mem H hp (hus hv)
    (by rw [hud _ hv]; exact hβ)
  refine ⟨u, (mem_finSubsetsIn_iff B.tree).mpr ⟨hus, huf⟩, huk, β, hβ, hud, ?_⟩
  have hfit : Fits u t := fun v hv ↦ by rw [hud _ hv, hdt]; exact hle
  have hr (s : {s : ZFSet.{u} // s ∈ w}) : s.val = replacePrefix (F s) t := by
    obtain ⟨hst, hds⟩ := ZFSet.mem_sep.mp (hs s.property)
    apply B.recover hst ht (hF s) (hds.trans hdt.symm) (hsub s)
    rw [hd s]
    exact hdiff _ s.property
  ext s
  rw [B.mem_targets hus ht hfit]
  constructor
  · exact fun h ↦ ⟨_, (hu _).mpr ⟨⟨s, h⟩, rfl⟩, hr ⟨s, h⟩⟩
  rintro ⟨v, hv, rfl⟩
  obtain ⟨s, rfl⟩ := (hu v).mp hv
  rw [← hr s]
  exact s.property

end BranchLadder

end TopologyByExample.Forcing.TreePromises
