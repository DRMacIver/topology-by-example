/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupports
import all TopologyByExample.Spaces.RankedSupports

/-!
# Cardinalities of labels and ranked supports

Read a label by recording the ordinal at each finite address, with a
separate value for absent nodes. Conversely, varying even just the
index set of the children of a node gives continuum many labels.
Single-label supports distinguish all the resulting coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Set

namespace TopologyByExample.RankedSupports

open Classical in
private def entry : Label → List ℕ → Option OmegaOne
  | .node r _ _, [] => some r
  | .node _ s f, i :: l => if h : i ∈ s then entry (f ⟨i, h⟩) l else none

private theorem entry_nil (a : Label) : entry a [] = some (rank a) := by
  cases a
  rfl

private theorem entry_injective : Function.Injective entry := by
  intro a b h
  induction a generalizing b with
  | node r s f ih =>
    cases b with
    | node t u g =>
      have hrt : r = t := Option.some.inj (congrFun h [])
      have hsu : s = u := by
        ext i
        have he := congrFun h [i]
        by_cases hs : i ∈ s <;> by_cases hu : i ∈ u <;>
          simp [entry, hs, hu, entry_nil] at he ⊢
      subst t u
      congr 1
      funext i
      apply ih
      funext l
      simpa only [entry, dite_eq_left i.property] using congrFun h (i.val :: l)

/-- There are at most continuum many well-founded ranked trees. -/
theorem labels_le_continuum : #Label ≤ 𝔠 := by
  refine (mk_le_of_injective entry_injective).trans ?_
  rw [← power_def, mk_list_eq_aleph0]
  have h : #OmegaOne ≤ 𝔠 := by
    change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  rw [mk_option]
  exact (power_le_power_right ((add_le_add h
    (one_le_aleph0.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum))
    (c := ℵ₀)).trans_eq continuum_power_aleph0

private def repeatChild (r : OmegaOne) (s : Set ℕ) (a : Label) : Label :=
  .node r s fun _ ↦ a

private theorem valid_repeat {r : OmegaOne} {a : Label} (ha : Valid a) (hr : rank a < r)
    (s : Set ℕ) : Valid (repeatChild r s a) := by
  rw [valid_iff]
  refine ⟨?_, fun _ _ _ ↦ ⟨{a}, finite_singleton _, ?_⟩⟩
  · rintro _ ⟨_, rfl⟩
    exact ⟨hr, ha⟩
  rintro _ ⟨_, rfl⟩ _
  rfl

private theorem repeated_support (r : OmegaOne) (a : Label) :
    supp (repeatChild r univ a) = {a} := by
  simp [repeatChild, supp]

/-- The space of ranked supports has cardinality continuum. -/
theorem cardinality : #Space = 𝔠 := by
  refine le_antisymm ((mk_image_le.trans (mk_set_le _)).trans labels_le_continuum) ?_
  obtain ⟨_, a, ha, _⟩ := nonempty
  obtain ⟨r, hr⟩ := exists_gt (rank a)
  obtain ⟨t, ht⟩ := exists_gt r
  let b (s : Set ℕ) := repeatChild r s a
  let c (s : Set ℕ) := repeatChild t univ (b s)
  have hc (s) : Valid (c s) := valid_repeat (valid_repeat ha hr s) ht _
  let f (s : Set ℕ) : Space := ⟨code (c s), c s, hc s, rfl⟩
  have hi : Function.Injective f := by
    intro s u he
    have hcode : code (c s) = code (c u) := congrArg Subtype.val he
    have hm : b s ∈ supp (c u) := by
      rw [← code_true, ← hcode, code_true, repeated_support]
      rfl
    rw [repeated_support] at hm
    have heq : b s = b u := hm
    exact congrArg (fun z ↦ match z with | Label.node _ I _ => I) heq
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

/-- Countably many neighbourhoods cannot isolate the point of empty support. -/
theorem not_gdeltaPoints : ¬∀ x : Space, IsGδ ({x} : Set Space) := by
  intro h
  choose a hr hs using fun r ↦ realize ∅ countable_empty r
  have hv (r) : Valid (a r) := by
    rw [valid_iff, hs]
    exact ⟨fun _ h ↦ h.elim, fun _ _ _ ↦ ⟨∅, finite_empty, fun _ h ↦ h.elim⟩⟩
  let x : Space := ⟨code (a ⊥), a ⊥, hv _, rfl⟩
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp (h x)
  have hx (n) : x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x) n
  have pat (n) : ∃ K : Set Label, K.Finite ∧
      ∀ y : Space, EqOn y.val x.val K → y ∈ U n := by
    obtain ⟨W, hw, heq⟩ := isOpen_induced_iff.mp (ho n)
    obtain ⟨K, hk, hp⟩ := finite_pattern hw (b := a ⊥)
      (show x ∈ Subtype.val ⁻¹' W from heq.symm ▸ hx n)
    rw [← heq]
    refine ⟨K, hk, ?_⟩
    rintro ⟨_, b, _, rfl⟩ hy
    exact hp b hy
  choose K hk hp using pat
  have hc := (countable_iUnion fun n ↦ (hk n).countable).image rank
  obtain ⟨r, _, hn⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  obtain ⟨t, ht⟩ := exists_gt r
  let b := repeatChild t univ (a r)
  have hb : Valid b := valid_repeat (hv r) ((hr r).trans_lt ht) _
  let y : Space := ⟨code b, b, hb, rfl⟩
  have hy : y ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ hp n y ?_
    intro d hd
    have hne : d ≠ a r := by
      rintro rfl
      exact hn ⟨_, mem_iUnion.mpr ⟨n, hd⟩, hr r⟩
    change code b d = code (a ⊥) d
    simp [code, b, repeated_support, hs, hne]
  have heq : code b = code (a ⊥) :=
    congrArg Subtype.val (show y = x from mem_singleton_iff.mp (he.symm ▸ hy))
  have hm : a r ∈ supp (a ⊥) := by rw [← code_true, ← heq, code_true, repeated_support]; rfl
  simp only [hs, notMem_empty] at hm

end TopologyByExample.RankedSupports
