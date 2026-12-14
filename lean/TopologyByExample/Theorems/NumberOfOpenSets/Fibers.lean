/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.Basic
public import Mathlib.Order.Zorn

/-!
# Classifying open sets by a family of basic neighborhoods

Shelah, Sh:233, Definitions 2.7–2.8 and Facts 2.9–2.10.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Cardinal
namespace TopologyByExample.ShelahOpenFibers

/-- The type of open subsets of the space. -/
abbrev O (X : Type) [TopologicalSpace X] := {s : Set X // IsOpen s}

variable {X : Type} [TopologicalSpace X]

/-- None of the chosen basis sets lies inside u, but every pairwise overlap does. -/
def Good (B : Set (O X)) (u : O X) (T : Set (O X)) : Prop :=
  T ⊆ B ∧ (∀ v ∈ T, ¬ v.val ⊆ u.val) ∧ T.Pairwise fun a b => a.val ∩ b.val ⊆ u.val

theorem exists_max_good (B : Set (O X)) (u : O X) :
    ∃ T, Maximal (Good B u) T := by
  apply zorn_subset {T | Good B u T}
  intro c hc hchain
  refine ⟨⋃₀ c,⟨?_,?_,?_⟩,fun T hT => subset_sUnion_of_mem hT⟩
  · rintro v ⟨T,hTc,hv⟩
    exact (hc hTc).1 hv
  · rintro v ⟨T,hTc,hv⟩
    exact (hc hTc).2.1 _ hv
  · rintro a ⟨T,hT,ha⟩ b ⟨S,hS,hb⟩ hne
    obtain ⟨R,hR,hTR,hSR⟩ := hchain.directedOn _ hT _ hS
    exact (hc hR).2.2 (hTR ha) (hSR hb) hne

/-- Every basic member compatible with all the chosen overlaps already lies in the open set. -/
def Saturated (B : Set (O X)) (u : O X) (T : Set (O X)) : Prop :=
  ∀ b ∈ B, (∀ v ∈ T, b.val ∩ v.val ⊆ u.val) → b.val ⊆ u.val

theorem maximal_iff_sat {B : Set (O X)} {u : O X} {T : Set (O X)} :
    Maximal (Good B u) T ↔ Good B u T ∧ Saturated B u T := by
  classical
  constructor
  · intro hm
    refine ⟨hm.1,?_⟩
    intro b hb hover
    by_contra hn
    have hnew : b ∉ T := fun ht => hn (by simpa using hover b ht)
    have hg : Good B u (insert b T) := by
      refine ⟨insert_subset hb hm.1.1,?_,?_⟩
      · rintro v (rfl|hv)
        · exact hn
        · exact hm.1.2.1 _ hv
      · rintro v (rfl|hv) w (rfl|hw) hne
        · exact (hne rfl).elim
        · exact hover w hw
        · rw [inter_comm]; exact hover v hv
        · exact hm.1.2.2 hv hw hne
    exact hnew ((hm.2 hg (subset_insert _ _)) (mem_insert _ _))
  · rintro ⟨hg,hs⟩
    refine ⟨hg,?_⟩
    intro T' hg' hsub b hb
    by_contra hn
    apply hg'.2.1 b hb
    apply hs b (hg'.1 hb)
    intro v hv
    exact hg'.2.2 hb (hsub hv) (fun he => hn (he ▸ hv))

/-- Open choices inside v which include all overlaps and omit some point of v. -/
def Piece (T : Set (O X)) (v : T) :=
  {s : O X // s.val ⊆ v.val.val ∧ ¬ v.val.val ⊆ s.val ∧
    ∀ w : T, w ≠ v → w.val.val ∩ v.val.val ⊆ s.val}

/-- The open sets that have this same maximal family. -/
def fiber (B T : Set (O X)) := {u : O X // Maximal (Good B u) T}

/-- The portion of an open set inside a chosen basic neighborhood. -/
def traces (B T : Set (O X)) (u : fiber B T) (v : T) : Piece T v :=
  ⟨⟨v.val.val ∩ u.val.val, v.val.property.inter u.val.property⟩,inter_subset_left,
    fun h => u.property.1.2.1 _ v.property (fun _ hx => (h hx).2),
    fun w hne _ hx => ⟨hx.2,u.property.1.2.2 w.property v.property (Subtype.coe_ne_coe.mpr hne) hx⟩⟩

/-- The largest open set consistent with a given tuple of local traces. -/
def reconstruct (T : Set (O X)) (j : ∀ v : T, Piece T v) : O X :=
  ⟨⋃ (b : {a : O X // ∀ v : T, a.val ∩ v.val.val ⊆ (j v).val.val}),b.val.val,
    isOpen_iUnion (fun b => b.val.property)⟩

theorem trace_reconstruct (T : Set (O X)) (j : ∀ v : T, Piece T v) (v : T) :
    v.val.val ∩ (reconstruct T j).val = (j v).val.val := by
  ext x
  constructor
  · rintro ⟨hv,hu⟩
    obtain ⟨b,hb⟩ := mem_iUnion.mp hu
    exact b.property _ ⟨hb,hv⟩
  · intro hj
    refine ⟨(j v).property.1 hj,mem_iUnion.mpr ⟨⟨(j v).val,?_⟩,hj⟩⟩
    intro w
    by_cases he : v = w
    · subst w; exact inter_subset_left
    · intro z hz
      exact (j w).property.2.2 _ he ⟨(j v).property.1 hz.1,hz.2⟩

theorem good_discrete {B T : Set (O X)} {u : O X} (h : Good B u T) :
    ∃ f : T → X, Injective f ∧ IsDiscrete (range f) := by
  classical
  have ex (v : T) : ∃ x, x ∈ v.val.val ∧ x ∉ u.val := Set.not_subset.mp (h.2.1 _ v.property)
  choose f hf using ex
  have iso (v w : T) (hvw : f w ∈ v.val.val) : w = v := by
    by_contra hn
    exact (hf w).2 (h.2.2 w.property v.property (Subtype.coe_ne_coe.mpr hn) ⟨(hf w).1,hvw⟩)
  refine ⟨f,fun v w e => iso w v (e ▸ (hf w).1),?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro x ⟨v,rfl⟩
  refine ⟨v.val.val,v.val.property,?_⟩
  ext z
  constructor
  · rintro ⟨hz,w,rfl⟩
    exact congrArg f (iso v w hz)
  · rintro rfl
    exact ⟨(hf v).1,mem_range_self v⟩

/-- The families that occur as maximal families for some open set. -/
abbrev admissible (B : Set (O X)) := {T : Set (O X) // ∃ u : O X, Maximal (Good B u) T}

/-- Every neighborhood of a point outside the exceptional set contains a basic neighborhood. -/
def RefinesOff (B : Set (O X)) (P : Set X) : Prop :=
  ∀ (u : O X) x, x ∉ P → x ∈ u.val → ∃ b ∈ B, x ∈ b.val ∧ b.val ⊆ u.val

theorem partial_fiber_bound {B T : Set (O X)} {P : Set X} (hb : RefinesOff B P) :
    #(fiber B T) ≤ #(Set P) * prod (fun v : T => #(Piece T v)) := by
  let enc (u : fiber B T) : Set P × (∀ v : T, Piece T v) :=
    (Subtype.val ⁻¹' u.val.val,traces B T u)
  have inj : Injective enc := by
    intro u w he
    apply Subtype.ext
    apply Subtype.ext
    have sub (u w : fiber B T) (h : enc u = enc w) : u.val.val ⊆ w.val.val := by
      intro x hx
      by_cases hp : x ∈ P
      · exact (show (⟨x,hp⟩ : P) ∈ (enc w).1 from h ▸ (show _ ∈ (enc u).1 from hx))
      · obtain ⟨a,ha,hxa,haw⟩ := hb _ _ hp hx
        apply (maximal_iff_sat.mp w.property).2 a ha _ hxa
        intro v hv y hy
        let b : T := ⟨v,hv⟩
        have hh := congrArg (fun p : Set P × (∀ v : T, Piece T v) => y ∈ (p.2 b).val.val) h
        exact (show y ∈ (traces B T w b).val.val from (Eq.to_iff hh).mp ⟨hy.2,haw hy.1⟩).2
    exact Subset.antisymm (sub u w he) (sub w u he.symm)
  exact (mk_le_of_injective inj).trans_eq (by simp)

theorem piece_product_le_open (B : Set (O X)) (T : admissible B) :
    prod (fun v : T.val => #(Piece T.val v)) ≤ #{U : Set X | IsOpen U} := by
  rw [← mk_pi]
  apply mk_le_of_injective (f := reconstruct T.val)
  intro a b h
  funext v
  apply Subtype.ext
  apply Subtype.ext
  rw [← trace_reconstruct T.val a v,h,trace_reconstruct]

/-- The number of open sets is at most the sum, over admissible families `T`, of
`2 ^ #P` times the product of the pieces of `T`. -/
theorem count_le_partial_sum (B : Set (O X)) (P : Set X) (hb : RefinesOff B P) :
    #{U : Set X | IsOpen U} ≤ sum (fun T : admissible B =>
      #(Set P) * prod (fun v : T.val => #(Piece T.val v))) := by
  classical
  choose t ht using exists_max_good B
  let enc (u : O X) : Σ T : admissible B, fiber B T.val :=
    ⟨⟨t u,u,ht u⟩,u,ht u⟩
  have inj : Injective enc := fun _ _ h =>
      congrArg (fun q : Σ T : admissible B, fiber B T.val => q.2.val) h
  calc
    _ ≤ _ := mk_le_of_injective inj
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ _ fun _ => partial_fiber_bound hb

end TopologyByExample.ShelahOpenFibers
