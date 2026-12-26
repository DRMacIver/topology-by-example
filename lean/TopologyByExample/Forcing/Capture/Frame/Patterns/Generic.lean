/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Priority
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns
public import TopologyByExample.Forcing.NoNewReals.Filter

/-!
# The generic coherent system

Countable closure ensures that the preparation adds no new countable
domains or assignments. The generic family covers every such domain
and consists of exactly the patterns coherent with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E X s t v a b e i j k : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The preparation adds no countable subsets of a ground set. We record that
their countability is already witnessed in the ground. -/
theorem old_countable {P : ForcingPoset M.carrier} (hP : IsCountablyClosedIn M.carrier P)
    (hG : IsGeneric P G) (hD : D ∈ M.carrier) (hX : X ∈ (M.extend P hG).carrier)
    (h : X ⊆ D) (hc : IsCountableIn (M.extend P hG).carrier X) :
    X ∈ M.carrier ∧ IsCountableIn M.carrier X := by
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x, hx⟩
  · exact ⟨empty_mem _, isCountableIn_empty⟩
  have hd : D ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hD
  obtain ⟨f, hf, rfl⟩ := exists_funsIn_ran_eq_of_isCountableIn hX hd h hc hx
  have hfm := countablyClosed_no_new_funs_omega M P hP hG hD f hf
  exact ⟨ran_mem hfm, hasInjectionIn_ran_of_func omega_mem hfm
    ((mem_funsIn omega_mem hd).mp hf).2⟩

variable {wide : Bool}

/-- The preparation is a no-new-reals forcing. -/
theorem noNew (hD : D ∈ M.carrier) (wide : Bool := false) : NoNewReals.NoNew (prep hD wide) :=
  fun _ hG _ he _ hx hs hc ↦ (old_countable (prep_closed hD wide) hG he hx hs hc).1

/-- In a generic filter membership is equivalent to compatibility with every member. -/
theorem mem_of_compatible {P : ForcingPoset V} (hG : IsGeneric P G)
    (ha : a ∈ P.P) (h : ∀ b ∈ G, P.Compat a b) : a ∈ G := by
  have ham := trans P.P_mem ha
  have hdef : Definable1 V (fun b ↦ P.Le b a ∨ P.Incompat a b) :=
    (((P.delta0_le 1 0).spec ham).or ((P.delta0_incompat 0 1).spec ham)).toDefinable
  obtain ⟨b, hb, hba, -⟩ := hG.meets_definable_denseBelow hG.one_mem hdef (by
    intro b hb _
    by_cases hc : P.Compat a b
    · obtain ⟨c, hc, hca, hcb⟩ := hc
      exact ⟨_, hc, hcb, Or.inl hca⟩
    · exact ⟨_, hb, P.le_refl _ hb, Or.inr hc⟩)
  exact hG.upward hb ha (hba.resolve_right (fun hn ↦ hn (h _ hb)))

/-- The union of all families in the preparation generic. -/
def anchors {D : ZFSet.{u}} {hD : D ∈ V} {G : Set ZFSet.{u}}
    (_ : IsGeneric (prep hD wide) G) := ZFSet.sUnion (genericSet (prep hD wide) G)

/-- Membership in the generic family. -/
theorem mem_anchors {hD : D ∈ V} {hG : IsGeneric (prep hD wide) G} :
    s ∈ anchors hG ↔ ∃ a ∈ G, s ∈ a := by
  rw [anchors, ZFSet.mem_sUnion]
  exact exists_congr fun _ ↦ and_congr_left' (mem_genericSet hG.subset)

/-- A family of old assignments belongs to the generic iff all its members do. -/
theorem mem_generic_iff {hD : D ∈ V} {hG : IsGeneric (prep hD wide) G}
    (ha : a ∈ (prep hD wide).P) : a ∈ G ↔ a ⊆ anchors hG := by
  refine ⟨fun hag _ hs ↦ mem_anchors.mpr ⟨a, hag, hs⟩, fun h ↦ mem_of_compatible hG ha ?_⟩
  intro b hb
  refine (prep_compat ha (hG.subset hb)).mpr fun s hs t ht ↦ ?_
  obtain ⟨c, hc, hs'⟩ := mem_anchors.mp (h hs)
  exact (prep_compat (hG.subset hc) (hG.subset hb)).mp (hG.toIsFilter.compat hc hb) s hs' t ht

/-- The generic family consists of old assignments. -/
theorem anchors_sub {hD : D ∈ V} (hG : IsGeneric (prep hD wide) G) :
    anchors hG ⊆ assignments V D wide := by
  intro s hs
  obtain ⟨a, ha, hs⟩ := mem_anchors.mp hs
  exact (mem_prep.mp (hG.subset ha)).2.1 hs

/-- Any old assignment coherent with the entire generic family already belongs to it. -/
theorem mem_anchors_of_coherent {hD : D ∈ V} {hG : IsGeneric (prep hD wide) G}
    (hs : s ∈ assignments V D wide) (hc : ∀ t ∈ anchors hG, Coherent s t) : s ∈ anchors hG := by
  have hp : insert s ∅ ∈ (prep hD wide).P :=
    (insert_prep (hD := hD) (empty_mem_families hD) hs
      (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)).mem_left
  refine mem_anchors.mpr ⟨_, mem_of_compatible hG hp ?_, ZFSet.mem_insert _ _⟩
  intro b hb
  refine (prep_compat hp (hG.subset hb)).mpr ?_
  intro r hr t ht
  obtain rfl : r = s := ZFSet.mem_singleton.mp hr
  exact hc t (mem_anchors.mpr ⟨b, hb, ht⟩)

/-- The generic family covers each old countable set of coordinates. -/
theorem anchors_cover {hD : D ∈ V} (hG : IsGeneric (prep hD wide) G)
    (hX : X ∈ V) (hs : X ⊆ D) (hc : IsCountableIn V X) :
    ∃ s ∈ anchors hG, X ⊆ dom s := by
  have hdef : Definable1 V (fun a ↦ ∃ s ∈ a, X ⊆ dom s) := by zfdef
  obtain ⟨a, ha, ⟨s, hs', hd⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hdef (by
    intro b hb _
    obtain ⟨s, hle, hd⟩ := exists_prep_cover hb hX hs hc
    exact ⟨_, hle.mem_left, hle, s, ZFSet.mem_insert _ _, hd ▸ fun _ h ↦ h⟩)
  exact ⟨_, mem_anchors.mpr ⟨a, ha, hs'⟩, hd⟩

/-- Countable partial assignments in the extension are old. -/
theorem assignments_eq {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD wide) G) :
    assignments (M.extend _ hG).carrier D wide = assignments M.carrier D wide := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  ext s
  have he : letters (M.extend _ hG).carrier wide = letters M.carrier wide := by
    cases wide with
    | false => rfl
    | true =>
      exact sigmaClosed_aleph1In_eq M _ ((isCountablyClosedIn_iff_isSigmaClosed _).mp
        (prep_closed hD true)) hG
  rw [mem_assignments (hsub hD), mem_assignments hD, he]
  constructor
  · rintro ⟨hm, hp, hf, hc⟩
    have hx : dom s ⊆ D := fun i hi ↦ by
      obtain ⟨j, hj⟩ := mem_dom.mp hi
      exact (ZFSet.pair_mem_prod.mp (hp hj)).1
    have hs' := assignment_countable (hsub hD) (wide := wide) (s := s)
      ((mem_assignments (hsub hD)).mpr ⟨hm, he.symm ▸ hp, hf, hc⟩)
    exact ⟨(old_countable (prep_closed hD wide) hG (prod_mem hD letters_mem) hm hp hs').1,
      hp, hf, (old_countable (prep_closed hD wide) hG hD (dom_mem hm) hx hc).2⟩
  · rintro ⟨hm, hp, hf, ⟨e, he, hi⟩⟩
    exact ⟨hsub hm, hp, hf, e, hsub he, hi⟩

/-- The generic family forms a coherent system on all countable domains in the extension. -/
theorem generic_system {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD wide) G) :
    System (M.extend _ hG).carrier D (anchors hG) wide where
  coords := subset_genericExtension _ hG.one_mem hD
  mem := sUnion_mem (genericSet_mem_genericExtension _ hG.toIsFilter)
  sub := by rw [assignments_eq hG]; exact anchors_sub hG
  coh := by
    intro s hs t ht
    obtain ⟨a, ha, hs⟩ := mem_anchors.mp hs
    obtain ⟨b, hb, ht⟩ := mem_anchors.mp ht
    exact (prep_compat (hG.subset ha) (hG.subset hb)).mp
      (hG.toIsFilter.compat ha hb) s hs t ht
  cover := by
    intro X hX hs hc
    obtain ⟨hx, hc'⟩ := old_countable (prep_closed hD wide) hG hD hX hs hc
    exact anchors_cover hG hx hs hc'

/-- Every pattern in the generic extension occurs in the generic family. -/
theorem patterns_eq_anchors {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD wide) G) :
    patterns (M.extend _ hG).carrier D (anchors hG) wide = anchors hG := by
  ext s
  refine ⟨fun hs ↦ ?_, (generic_system hG).anchor⟩
  obtain ⟨ha, hc⟩ := (generic_system hG).mem_patterns.mp hs
  rw [assignments_eq hG] at ha
  exact mem_anchors_of_coherent ha hc

end TopologyByExample.Forcing.CapturePatterns
