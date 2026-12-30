/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Attain

/-!
# Selecting a countable family for the high tuples

Reflect the relation of tuples of integer rows whose product of
projected cones fits in some member of the given open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

/-- All row names up to any given level form a countable set. -/
theorem countable_names (a : Ω) : {u : Node | u.1 ≤ a}.Countable := by
  have hc : (Iic a).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio a)).insert _
  refine (hc.prod (countable_univ (α := ℕ))).mono ?_
  exact fun u hu ↦ ⟨hu,mem_univ _⟩

/-- A name of a point in the sum, allowing the index to be specified. -/
theorem represent {x : P.X} {i : I} (h : x.1 = i) :
    ∃ v, x = ⟨i,P.pt i v⟩ := by
  subst i
  obtain ⟨v,hv⟩ := P.pt_onto x.1 x.2
  exact ⟨v,by rw [hv]⟩

variable {ι : Type*} {S : Set P.X} {U : ι → Set (Fin n → P.X)}

/-- For a fixed tuple of summands not using every projection,
a countable subfamily covers all sufficiently high tuples. -/
theorem selection [Nonempty (Fin n)] (ho : ∀ j, IsOpen (U j))
    (hc : P.power S n ⊆ ⋃ j, U j) (σ : Fin n → I) (hs : ∃ i, i ∉ range σ) :
    ∃ b, ∃ J : Set ι, J.Countable ∧ ∀ x ∈ P.power S n, (∀ k, (x k).1 = σ k) →
      (∀ k, b ≤ P.rank (x k)) → x ∈ ⋃ j ∈ J, U j := by
  let R := {p : Fin n → Node | ∃ j, P.box σ p ⊆ U j}
  obtain ⟨a,-,hr⟩ := P.reflects n R (levels.symm ⊥)
  let L := {u : Node | u.1 ≤ a}
  have : Countable L := (countable_names a).to_subtype
  let val (p : Fin n → L) := fun k ↦ (p k).val
  let A := {p : Fin n → L // val p ∈ R}
  choose g hg using fun p : A ↦ p.property
  refine ⟨levels a,range g,countable_range g,fun x hx he hl ↦ ?_⟩
  choose v hv using fun k ↦ P.represent (he k)
  have ht (k) : a ≤ (v k).1 := by
    have hk := hl k
    rw [hv k] at hk
    change levels a ≤ (P.part (σ k)).tree.height (P.pt (σ k) (v k)) at hk
    rwa [pt_height,levels.le_iff_le] at hk
  let y k := P.rows (v k).1 (v k).2
  choose π hπ using fun k ↦ P.free.mono (inTree_row _ _) (ht k)
  have hm (k) : x k ∈ P.cone (σ k) (a,π k) := by
    rw [hv k]
    exact P.mem_cone _ ⟨ht k,hπ k⟩
  obtain ⟨q,hq,hq',hj⟩ := P.attain ho hc hs hx hm
  have hw (u) (hu : Below P.rows a y u) :
      ∃ q, Coherent π q ∧ (∀ k, Le P.rows (u k) (q k)) ∧ Meets P.rows R q :=
    ⟨q,hq,fun k ↦ ((hu k).2.le (hπ k) (hu k).1.le).trans (hq' k),
      q,hj,fun _ ↦ Le.refl _⟩
  obtain ⟨p,hp,hp'⟩ := hr y π hπ hw
  let w : A := ⟨fun k ↦ ⟨p k,(hp' k).1.le⟩,hp⟩
  refine mem_iUnion₂.mpr ⟨g w,mem_range_self _,hg w ?_⟩
  intro k
  rw [hv k]
  exact P.mem_cone _ ⟨(hp' k).1.le.trans (ht k),(hp' k).2⟩

end Family

end TopologyByExample.ProjectivePowers
