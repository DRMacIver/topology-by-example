/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Operators.DuplicateSelections
import TopologyByExample.Spaces.MichaelLine
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Spaces.MichaelTail

/-!
# An ω-Rothberger subspace of the Michael line under CH

Take a set of reals containing the rationals such that every countable open
family covering the finite sets of rationals covers all finite sets off a
countable exception set. Give it the topology of the Michael line, in which
irrational points are isolated. In a block of innings cover each finite set
of rationals in turn, including a fixed auxiliary finite set in every choice.
The real open sets obtained this way cover every finite set outside a
countable exception set.

Close a countable set under the operation taking an auxiliary finite set
to all the exceptions for all the blocks. Assign one block per finite part
of this countable set. Each finite subset of the space is covered in the
block assigned to its intersection with the countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined CoverGames LuzinGeneric

namespace MichaelSubspace

private abbrev Carrier (S : Set ℝ) := ↥(MichaelLine.toReal ⁻¹' S)

variable {S : Set ℝ}

private noncomputable def real (x : Carrier S) := MichaelLine.toReal x.val

private theorem injective : Function.Injective (real (S := S)) :=
  MichaelLine.toReal.injective.comp Subtype.val_injective

private theorem lift {x : ℝ} (hx : x ∈ S) : ∃ y : Carrier S, real y = x :=
  ⟨⟨MichaelLine.toReal.symm x, by simpa using hx⟩, MichaelLine.toReal.apply_symm_apply _⟩

private theorem not_hereditarily_lindelof (hs : ¬S.Countable) :
    ¬HereditarilyLindelofSpace (Carrier S) := by
  intro _
  let D := {x : Carrier S | Irrational (real x)}
  have hd : IsDiscrete D := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    have ho : IsOpen ({x} : Set (Carrier S)) := by
      rw [← Subtype.val_injective.preimage_image ({x} : Set (Carrier S)), image_singleton]
      exact (MichaelLine.isOpen_singleton hx).preimage continuous_subtypeVal
    exact ⟨{x}, ho, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  have hc := (HereditarilyLindelofSpace.isLindelof D).countable_of_isDiscrete hd
  apply hs
  refine (realSeed_countable.union (hc.image real)).mono ?_
  intro x hx
  obtain ⟨y, rfl⟩ := lift hx
  exact or_iff_not_imp_left.mpr fun h ↦ ⟨y, h, rfl⟩

private noncomputable def core (V : Set (Carrier S)) := interior (real '' Vᶜ)ᶜ

private theorem core_at_seed (hs : realSeed ⊆ S) {V : Set (Carrier S)} (ho : IsOpen V)
    {x : ℝ} (hx : x ∈ realSeed) (hh : real ⁻¹' {x} ⊆ V) : x ∈ core V := by
  obtain ⟨y, rfl⟩ := lift (hs hx)
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  have hq : ¬Irrational (MichaelLine.toReal y.val) := fun h ↦ h hx
  obtain ⟨W, hw, hW⟩ := (MichaelLine.mem_nhds_of_not_irrational hq).mp
    (hu.mem_nhds (hh (show y ∈ real ⁻¹' {real y} from rfl)))
  exact mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset hw fun _ h ↦ by
    rintro ⟨z, hz, rfl⟩
    exact hz (hW h))

private def Concentrated (S : Set ℝ) :=
  ∀ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) → OmegaCovers U realSeed →
    ∃ D : Set ℝ, D.Countable ∧ OmegaCovers U (S \ D)

private theorem block (hs : realSeed ⊆ S) (hc : Concentrated S) (F : Finset (Carrier S))
    (U : ℕ → Set (Set (Carrier S))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ V : ℕ → Set (Carrier S), (∀ n, V n ∈ U n) ∧
      ∃ D : Set (Carrier S), D.Countable ∧ ∀ A : Set (Carrier S), A.Finite →
        A ∩ D ⊆ F → ∃ n, A ⊆ V n := by
  obtain ⟨E, he, hE⟩ := AlexandroffDuplicate.exists_enum realSeed_countable
  choose V hv h using fun n ↦ (hu n).2.2.2 _
    (F.finite_toSet.union ((E n).finite_toSet.preimage injective.injOn))
  have hcore : OmegaCovers (fun n ↦ core (V n)) realSeed := by
    intro A ha
    obtain ⟨n, rfl⟩ := hE A ha
    exact ⟨n, fun x hx ↦ core_at_seed hs ((hu n).2.1 _ (hv n)) (he n hx)
      fun y hy ↦ h n (.inr (show real y ∈ (E n : Set ℝ) from
        mem_of_eq_of_mem (show real y = x from hy) hx))⟩
  obtain ⟨D, hd, hD⟩ := hc _ (fun _ ↦ isOpen_interior) hcore
  refine ⟨V, hv, real ⁻¹' D, hd.preimage injective, fun A ha hA ↦ ?_⟩
  have hf := (show (A \ (F : Set (Carrier S))).Finite from ha.sdiff).image real
  obtain ⟨n, hn⟩ := hD hf.toFinset (by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := hf.mem_toFinset.mp hx
    exact ⟨y.prop, fun h ↦ hy.2 (hA ⟨hy.1, h⟩)⟩)
  refine ⟨n, fun x hx ↦ ?_⟩
  by_cases hxf : x ∈ F
  · exact h n (.inl hxf)
  by_contra hh
  exact interior_subset (hn (hf.mem_toFinset.mpr ⟨x, ⟨hx, hxf⟩, rfl⟩)) ⟨x, hh, rfl⟩

private theorem select (hs : realSeed ⊆ S) (hc : Concentrated S)
    (U : ℕ → Set (Set (Carrier S))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set (Carrier S), (∀ n, f n ∈ U n) ∧ Covers .omega (range f) := by
  choose V hv D hd h using fun k F ↦
    block hs hc F (fun n ↦ U (Nat.pair k n)) (fun _ ↦ hu _)
  obtain ⟨Z, hz, hZ⟩ := AlexandroffDuplicate.exists_closed (fun F ↦ ⋃ k, D k F)
    fun F ↦ countable_iUnion fun k ↦ hd k F
  obtain ⟨E, he, hE⟩ := AlexandroffDuplicate.exists_enum hz
  let f (n : ℕ) := V n.unpair.1 (E n.unpair.1) n.unpair.2
  refine ⟨f, ?_, fun A ha ↦ ?_⟩
  · intro n
    simpa only [Nat.pair_unpair] using hv n.unpair.1 (E n.unpair.1) n.unpair.2
  change A.Finite at ha
  have hf := ha.inter_of_left Z
  obtain ⟨k, hk⟩ := hE hf.toFinset fun x hx ↦ (hf.mem_toFinset.mp hx).2
  obtain ⟨n, hn⟩ := h k (E k) A ha (by
    intro x hx
    have hxz := hZ _ (he k) (mem_iUnion.mpr ⟨k, hx.2⟩)
    rw [hk]
    exact hf.mem_toFinset.mpr ⟨hx.1, hxz⟩)
  refine ⟨f (Nat.pair k n), mem_range_self _, ?_⟩
  simpa only [f, Nat.unpair_pair] using hn

private theorem omega (hs : realSeed ⊆ S) (hc : Concentrated S) :
    Wins .omega .one .sequence (Carrier S) := by
  classical
  choose! f hf hw using select hs hc
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun A ha ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hA⟩ := hw U hu A ha
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hA⟩

end MichaelSubspace

open MichaelSubspace

/-- Under CH an ω-Rothberger space with Gδ diagonal can have an
uncountable discrete subspace. -/
public theorem op11444_of_ch (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RankedTriple0765 := by
  obtain ⟨S, hs, hu, hc⟩ := MichaelTail.exists_set ch
  have hf : Continuous (real (S := S)) :=
    MichaelLine.continuous_toReal.comp continuous_subtypeVal
  exact ⟨Carrier S, inferInstance, gdeltaDiagonal_of_injective hf injective isClosed_diagonal.isGδ,
    not_hereditarily_lindelof hu, omega hs hc⟩

end TopologyByExample.OpenProblems.Resolved
