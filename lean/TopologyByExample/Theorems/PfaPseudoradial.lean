/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Pseudoradiality of countable-dimensional spaces of countable tightness under PFA

Assume the proper forcing axiom and that the continuum is `ℵ₂`. Then a compactly generated,
countably tight, countable-dimensional space is pseudoradial. No separation axiom is used.

The proof. Suppose that a radially closed set is not closed. Its preimage `H` under some continuous
map `g : K → X` from a compact Hausdorff space is not closed.

* `Conditions g` is a preorder of nonempty closed subsets `st p` of `K` which can be shrunk into
  open sets and away from the fibre of `g` over any neighbourhood of a given point, and in which
  directed families of size at most `ℵ₁` have lower bounds. Such conditions come from closed sets
  trapping points of `H`: they are infinite subsets of a sequence in `H` with no cluster point in
  `H` if there is one (`Conditions.ofSequence`), and otherwise decreasing families of closed sets of
  least possible length meeting `H` with intersection outside `H` (`Conditions.ofChain`).
* Below some condition, a fixed zero-dimensional piece `A` of `X` meets the image of every `st p` in
  topologically distinguishable points (`Conditions.exists_piece`).
* A recursion of length `ω₂` gives a decreasing sequence of conditions `q ξ` and points `w ξ` which
  decide every countable set of earlier points. The sets `{η | w η ∈ st (q ξ)}`, and the countable
  sets of points whose closure contains `A ∩ g '' st (q ξ)` for some `ξ`, are the large sets of the
  Dow–Juhász forcing. The `ω₁`-sequence it gives contradicts countable tightness
  (`Conditions.false_of_piece`). Only a pair separated by relatively disjoint neighbourhoods
  in each condition is needed for this last step (`Conditions.false_of_separated`).

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace Function

universe u v w

namespace TopologyByExample.PfaPseudoradial

open OrdinalCombinatorics CompactHausdorff SetTheory CardinalCharacteristics

/-- Dependent choice along a well-order: if every stage can be completed from the values at the
earlier stages, there is a function completing all stages. -/
private theorem exists_rec {I : Type v} {α : Type w} [LinearOrder I] [WellFoundedLT I]
    [Nonempty α] (R : I → (I → α) → α → Prop)
    (hloc : ∀ i f f', (∀ j < i, f j = f' j) → ∀ v, R i f v → R i f' v)
    (hstep : ∀ i f, (∀ j < i, R j f (f j)) → ∃ v, R i f v) : ∃ f, ∀ i, R i f (f i) := by
  classical
  let a : α := Classical.arbitrary α
  let F (i : I) (prev : ∀ j < i, α) (j : I) : α := if h : j < i then prev j h else a
  let f : I → α := wellFounded_lt.fix fun i prev ↦
    if h : ∃ v, R i (F i prev) v then h.choose else a
  have hf : ∀ i, f i = if h : ∃ v, R i (F i fun j _ ↦ f j) v then h.choose else a :=
    fun i ↦ wellFounded_lt.fix_eq _ i
  refine ⟨f, fun i ↦ ?_⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have hF : ∀ j < i, f j = F i (fun j _ ↦ f j) j := fun j hj ↦ by simp [F, hj]
    obtain ⟨v, hv⟩ := hstep i f ih
    have hex : ∃ v, R i (F i fun j _ ↦ f j) v := ⟨v, hloc i _ _ hF v hv⟩
    have h := hex.choose_spec
    rw [hf i, dite_eq_left hex]
    exact hloc i _ _ (fun j hj ↦ (hF j hj).symm) _ h

variable {K : Type u} [TopologicalSpace K] {X : Type u} [TopologicalSpace X] {g : K → X}

/-- Conditions for a map `g`: a preorder of nonempty closed sets `st p`, smaller elements being
stronger. -/
structure Conditions (g : K → X) where
  /-- The conditions. -/
  P : Type v
  /-- The order. -/
  [pre : Preorder P]
  /-- The closed set of a condition. -/
  st : P → Set K
  /-- The sets are closed. -/
  isClosed : ∀ p, IsClosed (st p)
  /-- The sets are nonempty. -/
  nonempty : ∀ p, (st p).Nonempty
  /-- Stronger conditions have smaller sets. -/
  anti : ∀ {p q}, p ≤ q → st p ⊆ st q
  /-- A condition can be shrunk into an open set that its set meets. -/
  restrict : ∀ p O, IsOpen O → (st p ∩ O).Nonempty → ∃ q ≤ p, st q ⊆ O
  /-- A condition can be shrunk away from a neighbourhood of the image of a point. -/
  escape : ∀ p, ∀ x ∈ st p, ∃ U, IsOpen U ∧ g x ∈ U ∧ ∃ q ≤ p, ∀ y ∈ st q, g y ∉ U
  /-- Directed families of size at most `ℵ₁` have lower bounds. -/
  lower : ∀ {J : Type} [Nonempty J], #J ≤ ℵ₁ → ∀ f : J → P,
    Directed (· ≥ ·) f → ∃ p, ∀ j, p ≤ f j

namespace Conditions

attribute [instance] Conditions.pre

/-- If `X` is covered by countably many sets, then below some condition one of them contains images
of two topologically distinguishable points of every `st p`. -/
theorem exists_piece (C : Conditions.{u, v} g) [Nonempty C.P] {A : ℕ → Set X}
    (hA : ⋃ n, A n = Set.univ) :
    ∃ n p₀, ∀ p ≤ p₀, ∃ a ∈ C.st p, ∃ b ∈ C.st p, g a ∈ A n ∧ g b ∈ A n ∧
      ¬ Inseparable (g a) (g b) := by
  by_contra! h
  have hstep : ∀ n p, ∃ q ≤ p, ∀ x ∈ C.st q, g x ∉ A n := fun n p ↦ by
    obtain ⟨q, hq, hins⟩ := h n p
    by_cases hx : ∃ x ∈ C.st q, g x ∈ A n
    · obtain ⟨x, hx, hxA⟩ := hx
      obtain ⟨U, hU, hxU, r, hr, hrU⟩ := C.escape q x hx
      exact ⟨r, hr.trans hq, fun y hy hyA ↦ hrU y hy
        (((hins x hx y (C.anti hr hy) hxA hyA).mem_open_iff hU).1 hxU)⟩
    · push Not at hx
      exact ⟨q, hq, hx⟩
  choose s hs hsA using hstep
  let f : ℕ → C.P := fun n ↦ Nat.rec (Classical.arbitrary C.P) (fun n p ↦ s n p) n
  have hf : Antitone f := antitone_nat_of_succ_le fun n ↦ hs n _
  obtain ⟨p, hp⟩ := C.lower (J := ℕ) (by simp) f
    (directed_of_isDirected_le fun _ _ hab ↦ hf hab)
  obtain ⟨x, hx⟩ := C.nonempty p
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hA ▸ mem_univ (g x))
  exact hsA n (f n) x (C.anti (hp (n + 1)) hx) hn

end Conditions

/-! ### The index type of length `ω₂` -/

/-- The stages below `ω₂`. -/
private abbrev Idx := (ℵ_ 2 : Cardinal.{0}).ord.ToType

private theorem aleph0_lt_two : (ℵ₀ : Cardinal.{0}) < ℵ_ 2 :=
  aleph0_lt_aleph_one.trans (aleph_lt_aleph.2 (by norm_num))

private theorem card_idx : #Idx = ℵ_ 2 := by rw [mk_toType, card_ord]

private instance : NoMaxOrder Idx := noMaxOrder_ord_toType_wf aleph0_lt_two.le

private instance : Nonempty Idx := by
  rw [← mk_ne_zero_iff, card_idx]
  exact (aleph0_pos.trans aleph0_lt_two).ne'

private theorem succ_one : Order.succ (ℵ₁ : Cardinal.{0}) = ℵ_ 2 := by
  rw [← one_add_one_eq_two, ← Cardinal.succ_aleph]

private theorem card_Iio_le (ξ : Idx) : #(Iio ξ) ≤ ℵ₁ :=
  Order.lt_succ_iff.1 ((mk_Iio_ord_lt_wf ξ).trans_eq succ_one.symm)

private theorem isRegular_two : (ℵ_ 2 : Cardinal.{0}).IsRegular :=
  succ_one ▸ isRegular_succ aleph0_lt_aleph_one.le

private theorem exists_gt_of_countable {Z : Set Idx} (hZ : Z.Countable) : ∃ b, ∀ z ∈ Z, z < b := by
  by_contra! h
  have hc : IsCofinal Z := fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt a
    obtain ⟨z, hz, hbz⟩ := h b
    exact ⟨z, hz, hb.le.trans hbz⟩
  have h1 := Order.cof_le hc
  rw [Ordinal.cof_toType, isRegular_two.cof_ord] at h1
  exact (h1.trans (le_aleph0_iff_set_countable.2 hZ)).not_gt aleph0_lt_two

/-- If the continuum is `ℵ₂`, the countable subsets of `ω₂` can be listed in length `ω₂` with each
of them occurring cofinally often. -/
private theorem exists_list (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) :
    ∃ b : Idx → Set Idx, ∀ S : Set Idx, S.Countable → ∀ η, ∃ ξ, η ≤ ξ ∧ b ξ = S := by
  have hcard : #Idx = #((ℕ → Option Idx) × Idx) := by
    have h1 : #(Option Idx) = 𝔠 := by
      rw [mk_option, card_idx, ← hc]
      exact add_one_eq aleph0_le_continuum
    have h2 : #(ℕ → Option Idx) = 𝔠 := by
      rw [← power_def, h1, mk_nat, continuum_power_aleph0]
    rw [mk_prod, lift_id, lift_id, h2, card_idx, ← hc, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  refine ⟨fun ξ ↦ {i | ∃ n, (e ξ).1 n = some i}, fun S hS η ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s : ℕ → Option Idx, {i | ∃ n, s n = some i} = S := by
    rcases S.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ none, by simp⟩
    · obtain ⟨t, rfl⟩ := hS.exists_eq_range hne
      exact ⟨fun n ↦ some (t n), by ext; simp⟩
  by_contra! h
  have hlt : ∀ ζ, e.symm (s, ζ) < η := fun ζ ↦ by
    by_contra hle
    exact h _ (not_lt.1 hle) (by simpa using hs)
  have hinj : Injective fun ζ ↦ (⟨e.symm (s, ζ), hlt ζ⟩ : Iio η) := fun ζ ζ' heq ↦ by
    have := e.symm.injective (Subtype.ext_iff.1 heq)
    exact (Prod.ext_iff.1 this).2
  exact ((mk_le_of_injective hinj).trans_lt (mk_Iio_ord_lt_wf η)).ne card_idx

/-! ### The contradiction from a zero-dimensional piece -/

/-- In a zero-dimensional subspace, topologically distinguishable points are separated by a clopen
set containing the first. -/
private theorem exists_clopen {A : Set X} [ZeroDimensionalSpace A] {a b : A}
    (h : ¬ Inseparable (a : X) b) : ∃ W : Set A, IsClopen W ∧ a ∈ W ∧ b ∉ W := by
  rw [IsInducing.subtypeVal.inseparable_iff, inseparable_iff_forall_isOpen] at h
  push Not at h
  obtain ⟨U, hU, hab⟩ := h
  have hb := isTopologicalBasis_isClopen (X := A)
  rcases hab with ⟨ha, hb'⟩ | ⟨ha, hb'⟩
  · obtain ⟨W, hW, haW, hWU⟩ := hb.isOpen_iff.1 hU a ha
    exact ⟨W, hW, haW, fun h ↦ hb' (hWU h)⟩
  · obtain ⟨W, hW, hbW, hWU⟩ := hb.isOpen_iff.1 hU b hb'
    exact ⟨Wᶜ, hW.compl, fun h ↦ ha (hWU h), fun h ↦ h hbW⟩

/-- What the recursion of length `ω₂` asks of the condition `v.1` and the point `v.2` at the
stage `ξ`. -/
private structure Stage (C : Conditions.{u, v} g) (A : Set X) (b : Idx → Set Idx) (p₀ : C.P)
    (ξ : Idx) (f : Idx → C.P × K) (v : C.P × K) : Prop where
  le_base : v.1 ≤ p₀
  le_prev : ∀ η < ξ, v.1 ≤ (f η).1
  mem_piece : g v.2 ∈ A
  mem_prev : ∀ η < ξ, v.2 ∈ C.st (f η).1
  sep : ∃ W V : Set X, IsOpen W ∧ g v.2 ∈ W ∧ IsOpen V ∧
    (∀ x ∈ C.st v.1, g x ∈ V) ∧ ∀ a ∈ A, a ∈ W → a ∉ V
  decide : (∀ x ∈ C.st v.1, g x ∈ A → g x ∈ closure ((fun η ↦ g (f η).2) '' (b ξ ∩ Iio ξ))) ∨
    ∃ V, IsOpen V ∧ (∀ x ∈ C.st v.1, g x ∈ V) ∧
      Disjoint V ((fun η ↦ g (f η).2) '' (b ξ ∩ Iio ξ))

/-- Below `p₀`, two points of each condition can be separated relative to a common subspace. -/
@[expose] def Conditions.Separated (C : Conditions.{u, v} g) (A : Set X) (p₀ : C.P) : Prop :=
  ∀ p ≤ p₀, ∃ a ∈ C.st p, ∃ b ∈ C.st p, g a ∈ A ∧ g b ∈ A ∧
    ∃ W V : Set X, IsOpen W ∧ g a ∈ W ∧ IsOpen V ∧ g b ∈ V ∧ ∀ x ∈ A, x ∈ W → x ∉ V

private theorem exists_stages (hg : Continuous g) (C : Conditions.{u, v} g) {A : Set X}
    (b : Idx → Set Idx) {p₀ : C.P} (hp₀ : C.Separated A p₀) :
    ∃ f : Idx → C.P × K, ∀ ξ, Stage C A b p₀ ξ f (f ξ) := by
  have : Nonempty (C.P × K) := ⟨p₀, (C.nonempty p₀).choose⟩
  refine exists_rec (Stage C A b p₀) (fun ξ f f' hff' v hv ↦ ?_) fun ξ f hf ↦ ?_
  · have him : (fun η ↦ g (f η).2) '' (b ξ ∩ Iio ξ) = (fun η ↦ g (f' η).2) '' (b ξ ∩ Iio ξ) :=
      image_congr fun η hη ↦ by rw [hff' η hη.2]
    exact ⟨hv.le_base, fun η hη ↦ hff' η hη ▸ hv.le_prev η hη, hv.mem_piece,
      fun η hη ↦ hff' η hη ▸ hv.mem_prev η hη, hv.sep, him ▸ hv.decide⟩
  · let c : Option (Iio ξ) → C.P := fun o ↦ o.elim p₀ fun η ↦ (f η).1
    obtain ⟨p₁, hp₁⟩ := C.lower (J := Option (Iio ξ))
      (by
        rw [mk_option]
        exact add_le_of_le aleph0_lt_aleph_one.le (card_Iio_le ξ)
          (one_lt_aleph0.le.trans aleph0_lt_aleph_one.le)) c (by
        rintro (_ | η) (_ | ζ)
        · exact ⟨none, le_rfl, le_rfl⟩
        · exact ⟨some ζ, (hf ζ ζ.property).le_base, le_rfl⟩
        · exact ⟨some η, le_rfl, (hf η η.property).le_base⟩
        · rcases lt_trichotomy η.val ζ.val with h | h | h
          · exact ⟨some ζ, (hf ζ ζ.property).le_prev η h, le_rfl⟩
          · obtain rfl := Subtype.ext h
            exact ⟨some η, le_rfl, le_rfl⟩
          · exact ⟨some η, le_rfl, (hf η η.property).le_prev ζ h⟩)
    let T : Set X := (fun η ↦ g (f η).2) '' (b ξ ∩ Iio ξ)
    obtain ⟨p₂, hp₂, hT⟩ : ∃ p₂ ≤ p₁, (∀ x ∈ C.st p₂, g x ∈ A → g x ∈ closure T) ∨
        ∃ V, IsOpen V ∧ (∀ x ∈ C.st p₂, g x ∈ V) ∧ Disjoint V T := by
      by_cases h : ∀ x ∈ C.st p₁, g x ∈ A → g x ∈ closure T
      · exact ⟨p₁, le_rfl, Or.inl h⟩
      · push Not at h
        obtain ⟨x, hx, -, hxT⟩ := h
        obtain ⟨p₂, hp₂, h₂⟩ := C.restrict p₁ (g ⁻¹' (closure T)ᶜ)
          (isClosed_closure.isOpen_compl.preimage hg) ⟨x, hx, hxT⟩
        exact ⟨p₂, hp₂, Or.inr ⟨(closure T)ᶜ, isClosed_closure.isOpen_compl, h₂,
          disjoint_compl_left.mono_right subset_closure⟩⟩
    obtain ⟨y, hy, z, hz, hyA, -, W, V, hW, hyW, hV, hzV, hWV⟩ :=
      hp₀ p₂ (hp₂.trans (hp₁ none))
    obtain ⟨p₃, hp₃, h₃⟩ := C.restrict p₂ (g ⁻¹' V) (hV.preimage hg) ⟨z, hz, hzV⟩
    refine ⟨(p₃, y), (hp₃.trans hp₂).trans (hp₁ none),
      fun η hη ↦ (hp₃.trans hp₂).trans (hp₁ (some ⟨η, hη⟩)), hyA,
      fun η hη ↦ C.anti (hp₂.trans (hp₁ (some ⟨η, hη⟩))) hy,
      ⟨W, V, hW, hyW, hV, h₃, hWV⟩, ?_⟩
    rcases hT with hT | ⟨V', hV', h₂, hd⟩
    · exact Or.inl fun x hx ↦ hT x (C.anti hp₃ hx)
    · exact Or.inr ⟨V', hV', fun x hx ↦ h₂ x (C.anti hp₃ hx), hd⟩

private instance : Nonempty OrdinalCombinatorics.OmegaOne := by
  rw [← mk_ne_zero_iff]
  simpa using (aleph0_pos.trans aleph0_lt_aleph_one).ne'

/-- An `ω₁`-sequence in a Lindelöf space has a point in the closure of all its tails. -/
private theorem exists_mem_closure_tails [LindelofSpace K]
    (z : OrdinalCombinatorics.OmegaOne → K) : ∃ v, ∀ α, v ∈ closure (z '' Ici α) := by
  by_contra! hn
  let U (α : OrdinalCombinatorics.OmegaOne) := (closure (z '' Ici α))ᶜ
  have hcov : Set.univ ⊆ ⋃ α, U α := by
    intro v _
    obtain ⟨α, hα⟩ := hn v
    exact mem_iUnion.mpr ⟨α, hα⟩
  obtain ⟨D, hc, hs⟩ := isLindelof_univ.elim_countable_subcover U
    (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  obtain ⟨β, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable hc
  obtain ⟨α, ha, he⟩ := mem_iUnion₂.mp (hs (mem_univ (z β)))
  exact he (subset_closure ⟨β, (show α < β from hb ha).le, rfl⟩)

/-- By countable tightness, the image of a point in the closure of an `ω₁`-sequence is in the
closure of the image of an initial segment. -/
private theorem exists_initial [CountablyTightSpace X] (hg : Continuous g)
    {z : OrdinalCombinatorics.OmegaOne → K} {v : K} (hv : v ∈ closure (range z)) :
    ∃ δ, g v ∈ closure ((fun η ↦ g (z η)) '' Iio δ) := by
  have h : g v ∈ closure (range fun η ↦ g (z η)) := by
    have := image_closure_subset_closure_image hg (mem_image_of_mem g hv)
    rwa [← range_comp] at this
  obtain ⟨S, hS, hSc, hvS⟩ := CountablyTightSpace.out _ _ h
  choose! i hi using show ∀ s ∈ S, ∃ η, g (z η) = s from fun s hs ↦ hS hs
  obtain ⟨δ, hδ⟩ := OrdinalCombinatorics.exists_bound_of_countable (hSc.image i)
  have hSδ : S ⊆ (fun η ↦ g (z η)) '' Iio δ := fun s hs ↦
    ⟨i s, hδ (mem_image_of_mem i hs), hi s hs⟩
  exact ⟨δ, closure_mono hSδ hvS⟩

/-- Under PFA and `𝔠 = ℵ₂`, Lindelöfness and countable tightness rule out separation
relative to a fixed subspace below any condition. -/
theorem Conditions.false_of_separated [LindelofSpace K] [CountablyTightSpace X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hg : Continuous g) (C : Conditions.{u, v} g) {A : Set X}
    {p₀ : C.P} (hp₀ : C.Separated A p₀) : False := by
  classical
  have : Nonempty (C.P × K) := ⟨p₀, (C.nonempty p₀).choose⟩
  obtain ⟨b, hb⟩ := exists_list hc
  obtain ⟨f, hf⟩ := exists_stages hg C b hp₀
  let q (ξ : Idx) : C.P := (f ξ).1
  let w (ξ : Idx) : K := (f ξ).2
  have hq : ∀ {η ξ}, η ≤ ξ → C.st (q ξ) ⊆ C.st (q η) := fun {η ξ} h ↦ by
    rcases h.eq_or_lt with rfl | h
    · exact Subset.rfl
    · exact C.anti ((hf ξ).le_prev η h)
  have hw : ∀ {η ξ}, η < ξ → w ξ ∈ C.st (q η) := fun {η ξ} h ↦ (hf ξ).mem_prev η h
  have hwA : ∀ ξ, g (w ξ) ∈ A := fun ξ ↦ (hf ξ).mem_piece
  let R (ξ : Idx) : Set Idx := {η | w η ∈ C.st (q ξ)}
  let good (S : Set Idx) : Prop := S.Countable ∧
    ∃ ξ, ∀ x ∈ C.st (q ξ), g x ∈ A → g x ∈ closure ((fun η ↦ g (w η)) '' S)
  -- a set meeting every condition contains a good countable set
  have key : ∀ T : Set Idx, (∀ ξ, (T ∩ R ξ).Nonempty) → ∃ S ⊆ T, good S := by
    intro T hT
    by_contra! hno
    have hbad : ∀ S : Set Idx, S ⊆ T → S.Countable → ∃ ξ V, IsOpen V ∧
        (∀ x ∈ C.st (q ξ), g x ∈ V) ∧ Disjoint V ((fun η ↦ g (w η)) '' S) := by
      intro S hST hS
      obtain ⟨η, hη⟩ := exists_gt_of_countable hS
      obtain ⟨ξ, hξ, hbξ⟩ := hb S hS η
      have hS' : b ξ ∩ Iio ξ = S := by
        rw [hbξ]
        exact inter_eq_left.2 fun s hs ↦ (hη s hs).trans_le hξ
      rcases (hf ξ).decide with h | h
      · rw [hS'] at h
        exact (hno S hST ⟨hS, ξ, h⟩).elim
      · rw [hS'] at h
        exact ⟨ξ, h⟩
    choose! m V hV hmV hdis using hbad
    obtain ⟨t, ht⟩ := exists_rec
      (fun (α : OrdinalCombinatorics.OmegaOne) (t : OrdinalCombinatorics.OmegaOne → Idx) v ↦
        v ∈ T ∧ ∀ β ≤ α, v ∈ R (m (t '' Iio β)))
      (fun α t t' h v hv ↦ ⟨hv.1, fun β hβ ↦ by
        rw [← image_congr fun γ hγ ↦ h γ (lt_of_lt_of_le hγ hβ)]
        exact hv.2 β hβ⟩)
      (fun α t _ ↦ by
        have : Countable (Iic α) := by
          rw [← insert_Iio]
          exact ((to_countable (Iio α)).insert α).to_subtype
        obtain ⟨ξ, hξ⟩ := exists_gt_of_countable
          (countable_range fun β : Iic α ↦ m (t '' Iio β.val))
        obtain ⟨v, hvT, hv⟩ := hT ξ
        exact ⟨v, hvT, fun β hβ ↦ hq (hξ _ ⟨⟨β, hβ⟩, rfl⟩).le hv⟩)
    obtain ⟨v, hv⟩ := exists_mem_closure_tails fun α ↦ w (t α)
    have hv' : v ∈ closure (range fun α ↦ w (t α)) := by
      let α := Classical.arbitrary OrdinalCombinatorics.OmegaOne
      exact closure_mono (image_subset_range _ _) (hv α)
    obtain ⟨δ, hδ⟩ := exists_initial hg hv'
    have hsub : t '' Iio δ ⊆ T := by
      rintro _ ⟨β, -, rfl⟩
      exact (ht β).1
    have hcnt : (t '' Iio δ).Countable := (to_countable (Iio δ)).image t
    have hvm : v ∈ C.st (q (m (t '' Iio δ))) := by
      refine closure_minimal ?_ (C.isClosed _) (hv δ)
      rintro _ ⟨β, hβ, rfl⟩
      exact (ht β).2 δ hβ
    obtain ⟨y, hyV, η, hη, rfl⟩ := mem_closure_iff.1 hδ _ (hV _ hsub hcnt) (hmV _ hsub hcnt v hvm)
    exact disjoint_left.1 (hdis _ hsub hcnt) hyV ⟨t η, mem_image_of_mem t hη, rfl⟩
  let 𝒜 : Set (Set Idx) := {S | good S} ∪ range R
  have hsel : ∀ S ∈ 𝒜, ∃ S' ⊆ S, good S' := by
    rintro S (hS | ⟨ξ, rfl⟩)
    · exact ⟨S, Subset.rfl, hS⟩
    · refine key _ fun ζ ↦ ?_
      obtain ⟨η, hη⟩ := exists_gt (max ξ ζ)
      exact ⟨η, hw ((le_max_left _ _).trans_lt hη), hw ((le_max_right _ _).trans_lt hη)⟩
  choose! sel hselS hsel using hsel
  choose W V hW hwW hV hqV hWV using fun ξ ↦ (hf ξ).sep
  let ι (ξ : Idx) : A := ⟨g (w ξ), hwA ξ⟩
  have hιcl : ∀ (S : Set Idx) (η : Idx), g (w η) ∈ closure ((fun η ↦ g (w η)) '' S) →
      ι η ∈ closure (ι '' S) := fun S η h ↦ by
    rw [closure_subtype, image_image]
    exact h
  have hRV : ∀ ξ, ι '' R ξ ⊆ (Subtype.val ⁻¹' W ξ)ᶜ := by
    rintro ξ _ ⟨η, hη, rfl⟩ h
    exact hWV ξ _ (hwA η) h (hqV ξ _ hη)
  let D : DJData A Idx :=
    { ι := ι
      𝒜 := 𝒜
      cl := fun S ↦ {η | S ∈ range R → η ∈ S}
      pick := fun B ↦ ⋃ S ∈ B, sel S
      pick_countable := fun B hB hB𝒜 ↦ hB.countable.biUnion fun S hS ↦ (hsel S (hB𝒜 hS)).1
      Z_nonempty := by
        intro B hB hBc
        have hstage : ∀ S ∈ B, ∃ ξ, ∀ η, ξ < η →
            (S ∈ range R → η ∈ S) ∧ ι η ∈ closure (ι '' sel S) := by
          intro S hS
          obtain ⟨-, ξ, hξ⟩ := hsel S (hB hS)
          have hcl : ∀ η, ξ < η → ι η ∈ closure (ι '' sel S) := fun η hη ↦
            hιcl _ _ (hξ _ (hw hη) (hwA η))
          by_cases hR : S ∈ range R
          · obtain ⟨ζ, rfl⟩ := hR
            exact ⟨max ξ ζ, fun η hη ↦ ⟨fun _ ↦ hw ((le_max_right _ _).trans_lt hη),
              hcl η ((le_max_left _ _).trans_lt hη)⟩⟩
          · exact ⟨ξ, fun η hη ↦ ⟨fun h ↦ (hR h).elim, hcl η hη⟩⟩
        choose! ξ hξ using hstage
        obtain ⟨η, hη⟩ := exists_gt_of_countable (hBc.image ξ)
        refine ⟨η, mem_iInter₂.2 fun S hS ↦ ?_⟩
        obtain ⟨h1, h2⟩ := hξ S hS η (hη _ (mem_image_of_mem ξ hS))
        refine ⟨h1, closure_mono (image_mono (subset_inter (hselS S (hB hS)) ?_)) h2⟩
        exact fun s hs ↦ mem_iUnion₂.2 ⟨{S}, ⟨finite_singleton S, singleton_subset_iff.2 hS⟩,
          mem_iUnion₂.2 ⟨S, rfl, hs⟩⟩
      U := fun ξ ↦ Subtype.val ⁻¹' W ξ
      away := R
      U_open := fun ξ ↦ (hW ξ).preimage continuous_subtypeVal
      mem_U := fun ξ ↦ hwW ξ
      away_mem := fun ξ ↦ Or.inr ⟨ξ, rfl⟩
      H_has_A := by
        intro H hH
        obtain ⟨S, hSH, hS⟩ := key H fun ξ ↦ by
          obtain ⟨η, hηH, hη⟩ := hH {R ξ} (singleton_subset_iff.2 (Or.inr ⟨ξ, rfl⟩))
            (countable_singleton _)
          exact ⟨η, hηH, mem_iInter₂.1 hη (R ξ) rfl ⟨ξ, rfl⟩⟩
        exact ⟨S, Or.inl hS, hSH⟩ }
  obtain ⟨x, hx⟩ := D.exists_sequence_of_pfa hPFA
  obtain ⟨v, hv⟩ := exists_mem_closure_tails fun α ↦ w (x α)
  have hv' : v ∈ closure (range fun α ↦ w (x α)) := by
    let α := Classical.arbitrary OrdinalCombinatorics.OmegaOne
    exact closure_mono (image_subset_range _ _) (hv α)
  obtain ⟨δ, hδ⟩ := exists_initial hg hv'
  obtain ⟨s, hs, hs'⟩ := hx δ
  have hvs : v ∈ C.st (q s) := by
    refine closure_minimal ?_ (C.isClosed _) (hv δ)
    rintro _ ⟨ζ, hζ, rfl⟩
    exact (hs' ζ hζ).1 ⟨s, rfl⟩
  obtain ⟨y, hyV, η, hη, rfl⟩ := mem_closure_iff.1 hδ _ (hV s) (hqV s v hvs)
  exact hWV s _ (hwA (x η)) (hs η hη) hyV

/-- Under PFA and `𝔠 = ℵ₂` there are no conditions for a map from a compact space to a countably
tight space such that a fixed zero-dimensional subspace contains images of two distinguishable
points of every condition below a given one. -/
theorem Conditions.false_of_piece [CompactSpace K] [CountablyTightSpace X] (hPFA : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hg : Continuous g) (C : Conditions.{u, v} g) {A : Set X}
    [ZeroDimensionalSpace A] {p₀ : C.P}
    (hp₀ : ∀ p ≤ p₀, ∃ a ∈ C.st p, ∃ b ∈ C.st p, g a ∈ A ∧ g b ∈ A ∧
      ¬ Inseparable (g a) (g b)) : False := by
  apply C.false_of_separated hPFA hc hg (A := A) (p₀ := p₀)
  intro p hp
  obtain ⟨y, hy, z, hz, hyA, hzA, hyz⟩ := hp₀ p hp
  obtain ⟨T, hT, hyT, hzT⟩ := exists_clopen (a := ⟨g y, hyA⟩) (b := ⟨g z, hzA⟩) hyz
  obtain ⟨W, hW, hWT⟩ := isOpen_induced_iff.1 hT.isOpen
  obtain ⟨V, hV, hVT⟩ := isOpen_induced_iff.1 hT.compl.isOpen
  refine ⟨y, hy, z, hz, hyA, hzA, W, V, hW, ?_, hV, ?_, ?_⟩
  · exact show (⟨g y, hyA⟩ : A) ∈ Subtype.val ⁻¹' W from hWT ▸ hyT
  · exact show (⟨g z, hzA⟩ : A) ∈ Subtype.val ⁻¹' V from hVT ▸ hzT
  intro x hx hxW hxV
  have h₁ : (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' W := hxW
  have h₂ : (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' V := hxV
  rw [hWT] at h₁
  rw [hVT] at h₂
  exact h₂ h₁

/-! ### Conditions from a sequence -/

/-- The cluster points of a sequence along a set of indices. -/
private def clusters (h : ℕ → K) (C : Set ℕ) : Set K :=
  {x | ∀ U ∈ 𝓝 x, {n ∈ C | h n ∈ U}.Infinite}

private theorem isClosed_clusters (h : ℕ → K) (C : Set ℕ) : IsClosed (clusters h C) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  simp only [clusters, mem_compl_iff, mem_ofPred_eq, not_forall, not_infinite] at hx
  obtain ⟨U, hU, hfin⟩ := hx
  filter_upwards [eventually_mem_nhds_iff.2 hU] with y hy hyc
  exact hyc U hy hfin

private theorem clusters_nonempty [CompactSpace K] (h : ℕ → K) {C : Set ℕ} (hC : C.Infinite) :
    (clusters h C).Nonempty := by
  by_contra hne
  have : ∀ x, ∃ U ∈ 𝓝 x, {n ∈ C | h n ∈ U}.Finite := fun x ↦ by
    by_contra! hx
    exact hne ⟨x, hx⟩
  choose U hU hfin using this
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover U fun x _ ↦ hU x
  refine hC ((t.finite_toSet.biUnion fun x _ ↦ hfin x).subset fun n hn ↦ ?_)
  obtain ⟨x, hx, hxn⟩ := mem_iUnion₂.1 (ht (mem_univ (h n)))
  exact mem_iUnion₂.2 ⟨x, hx, hn, hxn⟩

private theorem clusters_subset_of_isClosed {h : ℕ → K} {C : Set ℕ} {F : Set K} (hF : IsClosed F)
    (hC : {n ∈ C | h n ∉ F}.Finite) : clusters h C ⊆ F := fun x hx ↦ by
  by_contra hxF
  exact hx _ (hF.isOpen_compl.mem_nhds hxF) hC

private theorem clusters_mono {h : ℕ → K} {C C' : Set ℕ} (hC : (C \ C').Finite) :
    clusters h C ⊆ clusters h C' := fun x hx U hU hfin ↦
  hx U hU ((hfin.union hC).subset fun n hn ↦ by
    by_cases hn' : n ∈ C'
    · exact Or.inl ⟨hn', hn.2⟩
    · exact Or.inr ⟨hn.1, hn'⟩)

/-- Infinite sets of natural numbers, ordered by inclusion modulo finite sets. -/
private def Infinites : Type v := {C : ULift.{v} (Set ℕ) // C.down.Infinite}

private instance : Preorder Infinites.{v} where
  le C D := (C.val.down \ D.val.down).Finite
  le_refl C := by simp
  le_trans C D E h h' := (h.union h').subset fun n hn ↦ by
    by_cases hD : n ∈ D.val.down
    · exact Or.inr ⟨hD, hn.2⟩
    · exact Or.inl ⟨hn.1, hD⟩

/-- Under PFA, a sequence in the preimage of a radially closed set without cluster points in that
preimage gives conditions. -/
private def Conditions.ofSequence [CompactSpace K] [T2Space K] (hPFA : PFA)
    (hg : Continuous g) {B : Set X}
    (hB : RadialMore.ChainClosed B) (h : ℕ → K) (hh : ∀ n, g (h n) ∈ B)
    (hcl : ∀ x ∈ clusters h Set.univ, g x ∉ B) : Conditions.{u, v} g where
  P := Infinites.{v}
  st C := clusters h C.val.down
  isClosed C := isClosed_clusters h _
  nonempty C := clusters_nonempty h C.property
  anti := clusters_mono
  restrict := by
    rintro C O hO ⟨x, hx, hxO⟩
    obtain ⟨N, hN, hNc, hNO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hxO)
    refine ⟨⟨⟨{n ∈ C.val.down | h n ∈ N}⟩, hx N hN⟩, ?_, ?_⟩
    · change ({n ∈ C.val.down | h n ∈ N} \ C.val.down).Finite
      exact Set.finite_empty.subset fun n ⟨h, h'⟩ ↦ h' h.1
    · exact (clusters_subset_of_isClosed hNc
        (Set.finite_empty.subset fun n ⟨h, h'⟩ ↦ h' h.2)).trans hNO
  escape := by
    intro C x hx
    by_contra! hno
    have hfin : ∀ U, IsOpen U → g x ∈ U → {n ∈ C.val.down | g (h n) ∉ U}.Finite := by
      intro U hU hxU
      by_contra hinf
      obtain ⟨y, hy, hyU⟩ := hno U hU hxU ⟨⟨{n ∈ C.val.down | g (h n) ∉ U}⟩, hinf⟩
        (Set.finite_empty.subset fun n ⟨h, h'⟩ ↦ h' h.1)
      exact clusters_subset_of_isClosed (hU.isClosed_compl.preimage hg)
        (Set.finite_empty.subset fun n ⟨h, h'⟩ ↦ h' h.2) hy hyU
    have : Nonempty C.val.down := C.property.nonempty.to_subtype
    refine hcl x (clusters_mono (Set.finite_empty.subset fun n hn ↦ hn.2 (mem_univ n)) hx)
      (hB.mem (I := C.val.down) (f := fun n ↦ g (h n)) (fun n ↦ hh n) ?_)
    refine tendsto_nhds.2 fun U hU hxU ↦ ?_
    obtain ⟨N, hN⟩ := (hfin U hU hxU).bddAbove
    obtain ⟨c, hc, hNc⟩ := C.property.exists_gt N
    refine mem_atTop_sets.2 ⟨⟨c, hc⟩, fun n hn ↦ ?_⟩
    by_contra hnU
    exact (hN ⟨n.property, hnU⟩).not_gt (hNc.trans_le hn)
  lower := by
    intro J _ hJ f hf
    have hs : HasSFIP (range fun j ↦ (f j).val.down) := by
      classical
      intro G hG
      have hG' : ∀ s, ∃ j, s ∈ G → (f j).val.down = s := fun s ↦ by
        by_cases hs : s ∈ G
        · exact (hG hs).imp fun _ h _ ↦ h
        · exact ⟨Classical.arbitrary J, fun h ↦ (hs h).elim⟩
      choose i hi using hG'
      obtain ⟨z, hz⟩ := hf.finset_le (G.image i)
      have hfin : ∀ s ∈ (G : Set (Set ℕ)), ((f z).val.down \ (f (i s)).val.down).Finite :=
        fun s hs ↦ hz (i s) (Finset.mem_image_of_mem i hs)
      refine ((f z).property.sdiff (G.finite_toSet.biUnion hfin)).mono ?_
      intro n hn
      refine mem_iInter₂.2 fun s hs ↦ ?_
      by_contra hns
      exact hn.2 (mem_iUnion₂.2 ⟨s, hs, hn.1, by rwa [show (f (i s)).val.down = s from hi s hs]⟩)
    obtain ⟨S, hS, hSf⟩ := hasPseudoIntersection_of_maAlephOne
      (martinsAxiomKappa_alephOne_of_pfa hPFA) hs (mk_range_le.trans hJ)
    exact ⟨⟨⟨S⟩, hS⟩, fun j ↦ hSf _ ⟨j, rfl⟩⟩

/-! ### Conditions from a chain of uncountable length -/

private theorem nonempty_toType {κ : Cardinal.{u}} (hκ : ℵ₁ ≤ κ) : Nonempty κ.ord.ToType := by
  rw [← mk_ne_zero_iff, mk_toType, card_ord]
  exact ((aleph0_pos.trans aleph0_lt_aleph_one).trans_le hκ).ne'

/-- Decreasing families of closed sets, indexed by the stages below `κ`, which meet `H` but whose
intersection does not. -/
private structure Chains (κ : Cardinal.{u}) (H : Set K) where
  F : κ.ord.ToType → Set K
  isClosed : ∀ ξ, IsClosed (F ξ)
  anti : Antitone F
  meets : ∀ ξ, (H ∩ F ξ).Nonempty
  disj : ∀ x ∈ H, ∃ ξ, x ∉ F ξ

private instance (κ : Cardinal.{u}) (H : Set K) : Preorder (Chains κ H) where
  le C D := ∀ ξ, ∃ η, H ∩ C.F η ⊆ D.F ξ
  le_refl _ ξ := ⟨ξ, inter_subset_right⟩
  le_trans C D E h h' ξ := by
    obtain ⟨η, hη⟩ := h' ξ
    obtain ⟨ζ, hζ⟩ := h η
    exact ⟨ζ, fun x hx ↦ hη ⟨hx.1, hζ hx⟩⟩

/-- Let `κ` be uncountable, and suppose that fewer than `κ` closed sets whose finite intersections
meet the preimage `H` of a radially closed set have a common point in `H`. Then the decreasing
families of length `κ` are conditions. -/
private def Conditions.ofChain [CompactSpace K] [T2Space K] (hg : Continuous g) {B : Set X}
    (hB : RadialMore.ChainClosed B) {κ : Cardinal.{u}} (hκ : ℵ₁ ≤ κ)
    (hsmall : ∀ (J : Type u) (F : J → Set K), #J < κ → (∀ j, IsClosed (F j)) →
      (∀ s : Finset J, (g ⁻¹' B ∩ ⋂ j ∈ s, F j).Nonempty) → (g ⁻¹' B ∩ ⋂ j, F j).Nonempty) :
    Conditions.{u, u} g where
  P := Chains κ (g ⁻¹' B)
  st C := ⋂ ξ, closure (g ⁻¹' B ∩ C.F ξ)
  isClosed C := isClosed_iInter fun _ ↦ isClosed_closure
  nonempty C := by
    have := nonempty_toType hκ
    exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
      (directed_of_isDirected_le fun _ _ h ↦ closure_mono (inter_subset_inter_right _ (C.anti h)))
      (fun ξ ↦ (C.meets ξ).closure) (fun _ ↦ isClosed_closure.isCompact) fun _ ↦ isClosed_closure
  anti := by
    intro C D h x hx
    refine mem_iInter.2 fun ξ ↦ ?_
    obtain ⟨η, hη⟩ := h ξ
    exact closure_mono (subset_inter inter_subset_left hη) (mem_iInter.1 hx η)
  restrict := by
    rintro C O hO ⟨x, hx, hxO⟩
    obtain ⟨N, hN, hNc, hNO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hxO)
    refine ⟨⟨fun ξ ↦ C.F ξ ∩ N, fun ξ ↦ (C.isClosed ξ).inter hNc,
      fun _ _ h ↦ inter_subset_inter_left _ (C.anti h), fun ξ ↦ ?_, fun y hy ↦ ?_⟩,
      fun ξ ↦ ⟨ξ, fun y hy ↦ hy.2.1⟩, fun y hy ↦ ?_⟩
    · obtain ⟨y, hyN, hyB, hyF⟩ := mem_closure_iff_nhds.1 (mem_iInter.1 hx ξ) N hN
      exact ⟨y, hyB, hyF, hyN⟩
    · obtain ⟨ξ, hξ⟩ := C.disj y hy
      exact ⟨ξ, fun h ↦ hξ h.1⟩
    · have := nonempty_toType hκ
      exact hNO (closure_minimal (inter_subset_right.trans inter_subset_right) hNc
        (mem_iInter.1 hy (Classical.arbitrary _)))
  escape := by
    intro C x hx
    have := nonempty_toType hκ
    by_contra! hno
    have hev : ∀ U, IsOpen U → g x ∈ U → ∃ ξ, g ⁻¹' B ∩ C.F ξ ⊆ g ⁻¹' U := by
      intro U hU hxU
      by_contra! hall
      have hUc : IsClosed (g ⁻¹' Uᶜ) := hU.isClosed_compl.preimage hg
      obtain ⟨y, hy, hyU⟩ := hno U hU hxU ⟨fun ξ ↦ C.F ξ ∩ g ⁻¹' Uᶜ,
        fun ξ ↦ (C.isClosed ξ).inter hUc, fun _ _ h ↦ inter_subset_inter_left _ (C.anti h),
        fun ξ ↦ by
          obtain ⟨y, hy, hyU⟩ := not_subset.1 (hall ξ)
          exact ⟨y, hy.1, hy.2, hyU⟩,
        fun y hy ↦ (C.disj y hy).imp fun ξ hξ h ↦ hξ h.1⟩ fun ξ ↦ ⟨ξ, fun y hy ↦ hy.2.1⟩
      exact closure_minimal (inter_subset_right.trans inter_subset_right) hUc
        (mem_iInter.1 hy (Classical.arbitrary _)) hyU
    have hxF : ∀ ξ, x ∈ C.F ξ := fun ξ ↦
      closure_minimal inter_subset_right (C.isClosed ξ) (mem_iInter.1 hx ξ)
    choose a ha using C.meets
    have hxB : g x ∈ B := hB.mem (f := fun ξ ↦ g (a ξ)) (fun ξ ↦ (ha ξ).1) <|
      tendsto_nhds.2 fun U hU hxU ↦ by
        obtain ⟨ξ, hξ⟩ := hev U hU hxU
        exact mem_atTop_sets.2 ⟨ξ, fun η hη ↦ hξ ⟨(ha η).1, C.anti hη (ha η).2⟩⟩
    obtain ⟨ξ, hξ⟩ := C.disj x hxB
    exact hξ (hxF ξ)
  lower := by
    classical
    intro J _ hJ f hf
    have := nonempty_toType hκ
    obtain ⟨e⟩ : Nonempty (J ↪ κ.ord.ToType) := by
      rw [← lift_mk_le', mk_toType, card_ord]
      have h := lift_le.{u}.2 hJ
      rw [lift_aleph] at h
      simpa using h.trans (by simpa using hκ)
    let S (ξ : κ.ord.ToType) : Set K := ⋂ j, ⋂ _ : e j ≤ ξ, (f j).F ξ
    have hS : ∀ ξ, (g ⁻¹' B ∩ S ξ).Nonempty := by
      intro ξ
      have hfip := hsmall (Iic ξ) (fun ζ ↦ ⋂ j, ⋂ _ : e j = ζ, (f j).F ξ)
        (mk_Iic_ord_lt_wf (aleph0_lt_aleph_one.le.trans hκ) ξ)
        (fun ζ ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (f j).isClosed ξ) (by
          intro s
          let t : Finset J := (((s.image Subtype.val).finite_toSet).preimage
            e.injective.injOn).toFinset
          obtain ⟨z, hz⟩ := hf.finset_le t
          choose! η hη using fun j (hj : j ∈ t) ↦ hz j hj ξ
          obtain ⟨M, hM⟩ := (t.image η).exists_le
          obtain ⟨y, hyB, hy⟩ := (f z).meets M
          refine ⟨y, hyB, mem_iInter₂.2 fun ζ hζ ↦ mem_iInter₂.2 fun j hj ↦ ?_⟩
          have hjt : j ∈ t := by
            simp only [t, Finite.mem_toFinset, mem_preimage, Finset.coe_image, hj]
            exact mem_image_of_mem _ hζ
          exact hη j hjt ⟨hyB, (f z).anti (hM _ (Finset.mem_image_of_mem η hjt)) hy⟩)
      obtain ⟨y, hyB, hy⟩ := hfip
      exact ⟨y, hyB, mem_iInter₂.2 fun j hj ↦
        mem_iInter₂.1 (mem_iInter.1 hy ⟨e j, hj⟩) j rfl⟩
    refine ⟨⟨S, fun ξ ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (f j).isClosed ξ,
      fun ξ η h y hy ↦ mem_iInter₂.2 fun j hj ↦
        (f j).anti h (mem_iInter₂.1 hy j (hj.trans h)), hS, fun y hy ↦ ?_⟩, fun j ξ ↦ ?_⟩
    · obtain ⟨j⟩ := ‹Nonempty J›
      obtain ⟨ξ, hξ⟩ := (f j).disj y hy
      exact ⟨max ξ (e j), fun h ↦ hξ ((f j).anti (le_max_left _ _)
        (mem_iInter₂.1 h j (le_max_right _ _)))⟩
    · exact ⟨max ξ (e j), fun y hy ↦ (f j).anti (le_max_left _ _)
        (mem_iInter₂.1 hy.2 j (le_max_right _ _))⟩

/-- The preimage of a radially closed set under a map from a compact Hausdorff space is closed, or
there are conditions. -/
theorem exists_conditions [CompactSpace K] [T2Space K] (hPFA : PFA) (hg : Continuous g)
    {B : Set X} (hB : RadialMore.ChainClosed B) (hnc : ¬ IsClosed (g ⁻¹' B)) :
    ∃ C : Conditions.{u, u} g, Nonempty C.P := by
  classical
  let H := g ⁻¹' B
  let Bad (κ : Cardinal.{u}) : Prop := ∃ (J : Type u) (F : J → Set K), #J = κ ∧
    (∀ j, IsClosed (F j)) ∧ (∀ s : Finset J, (H ∩ ⋂ j ∈ s, F j).Nonempty) ∧
    ¬ (H ∩ ⋂ j, F j).Nonempty
  have hbad : {κ | Bad κ}.Nonempty := by
    by_contra hno
    refine hnc (isCompact_of_finite_subfamily_closed fun {J} F hF hd ↦ ?_).isClosed
    by_contra! hs
    exact hno ⟨#J, J, F, rfl, hF, fun s ↦ not_disjoint_iff_nonempty_inter.1 (hs s),
      fun h ↦ not_disjoint_iff_nonempty_inter.2 h hd⟩
  let κ := wellFounded_lt.min {κ | Bad κ} hbad
  have hsmall : ∀ (J : Type u) (F : J → Set K), #J < κ → (∀ j, IsClosed (F j)) →
      (∀ s : Finset J, (H ∩ ⋂ j ∈ s, F j).Nonempty) → (H ∩ ⋂ j, F j).Nonempty := by
    intro J F hJ hF hs
    by_contra hne
    exact wellFounded_lt.not_lt_min {κ | Bad κ} ⟨J, F, rfl, hF, hs, hne⟩ hJ
  obtain ⟨J, F, hJ, hF, hs, hne⟩ : Bad κ := wellFounded_lt.min_mem _ hbad
  by_cases hκ : ℵ₁ ≤ κ
  · have hκ0 : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans hκ
    let C : Conditions.{u, u} g := Conditions.ofChain hg hB hκ hsmall
    obtain ⟨e⟩ := Cardinal.eq.1 (show #κ.ord.ToType = #J by rw [mk_toType, card_ord, hJ])
    refine ⟨C, ⟨(⟨fun ξ ↦ ⋂ ζ : Iic ξ, F (e ζ), fun ξ ↦ isClosed_iInter fun _ ↦ hF _,
      fun ξ η h ↦ iInter_mono' fun ζ ↦ ⟨⟨ζ, ζ.property.trans h⟩, Subset.rfl⟩, fun ξ ↦ ?_,
      fun x hx ↦ ?_⟩ : Chains κ H)⟩⟩
    · refine hsmall (Iic ξ) (fun ζ ↦ F (e ζ)) (mk_Iic_ord_lt_wf hκ0 ξ) (fun _ ↦ hF _) fun s ↦ ?_
      refine (hs (s.image fun ζ : Iic ξ ↦ e ζ)).mono (inter_subset_inter_right _ fun x hx ↦ ?_)
      exact mem_iInter₂.2 fun ζ hζ ↦ mem_iInter₂.1 hx _ (Finset.mem_image_of_mem _ hζ)
    · by_contra! h
      refine hne ⟨x, hx, mem_iInter.2 fun j ↦ ?_⟩
      simpa using mem_iInter.1 (h (e.symm j)) ⟨e.symm j, self_mem_Iic⟩
  · have hcount : Countable J := by
      rw [← mk_le_aleph0_iff, hJ]
      exact lt_aleph_one_iff.1 (not_le.1 hκ)
    obtain ⟨i, hi⟩ := exists_injective_nat J
    let s (n : ℕ) : Finset J := ((Set.finite_Iic n).preimage hi.injOn).toFinset
    choose h hh using fun n ↦ hs (s n)
    have hcl : ∀ x ∈ clusters h Set.univ, g x ∉ B := fun x hx hxB ↦
      hne ⟨x, hxB, mem_iInter.2 fun j ↦ clusters_subset_of_isClosed (hF j)
        ((Set.finite_Iio (i j)).subset fun n hn ↦ by
          by_contra hle
          exact hn.2 (mem_iInter₂.1 (hh n).2 j (by simpa [s] using hle))) hx⟩
    exact ⟨Conditions.ofSequence hPFA hg hB h (fun n ↦ (hh n).1) hcl,
      ⟨(⟨⟨Set.univ⟩, infinite_univ⟩ : Infinites)⟩⟩

/-- Assume the proper forcing axiom and that the continuum is `ℵ₂`. A compactly generated, countably
tight, countable-dimensional space is pseudoradial. -/
theorem pseudoradial [CompactlyGeneratedSpace X] [CountablyTightSpace X]
    [h : CountableDimensionalSpace X] (hPFA : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) :
    RadialMore.Pseudo X := by
  refine ⟨fun B hB ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_⟩
  by_contra hnc
  obtain ⟨C, hC⟩ := exists_conditions hPFA hg hB hnc
  obtain ⟨A, hA, hA0⟩ := h.out
  obtain ⟨n, p₀, hp₀⟩ := C.exists_piece hA
  have := hA0 n
  exact C.false_of_piece hPFA hc hg hp₀

end TopologyByExample.PfaPseudoradial
