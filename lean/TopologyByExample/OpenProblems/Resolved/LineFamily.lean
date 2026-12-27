/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.OpenProblems.Resolved.LineTopology

/-!
# A large space whose only continuous self-maps are the constants and the identity

Let `X` be the disjoint union of the iterated power sets of the real line. The set of sequences in
`X` is as large as the power set of `X`, and so is the set of maps `X → X`. We go through the maps
with countable fibres that move as many points as there are in `X`. For each of them there are as
many sets as sequences in `X`, any two almost disjoint, on which the map is injective; so there is
one that is almost disjoint, with its image, from all sets that were chosen before. The images, with
sets through each point that are otherwise disjoint, are the lines of a topology of
`LineTopology`.

The space is separable, extremally disconnected and hereditarily Lindelöf, its retracts are closed,
and it contains an injective path, since a copy of the interval is kept almost disjoint from all
lines.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LineFamily

/-! ### Two general lemmas -/

private theorem biUnion_lt {α β : Type} {S : Set α} {A : α → Set β} {κ ν : Cardinal.{0}}
    (hν : ℵ₀ ≤ ν) (hκ : κ < ν) (hS : #S < ν) (h : ∀ s ∈ S, #(A s) ≤ κ) :
    #(⋃ s ∈ S, A s : Set β) < ν :=
  (mk_biUnion_le A S).trans_lt
    (mul_lt_of_lt hν hS ((ciSup_le' fun s : S ↦ h s.val s.property).trans_lt hκ))

private theorem union_lt {β : Type} {S T : Set β} {ν : Cardinal.{0}} (hν : ℵ₀ ≤ ν) (hS : #S < ν)
    (hT : #T < ν) : #(S ∪ T : Set β) < ν :=
  (mk_union_le S T).trans_lt (add_lt_of_lt hν hS hT)

/-- Transfinite recursion for a relation that depends on the earlier values. -/
private theorem transfinite {Ξ P : Type} [LinearOrder Ξ] [WellFoundedLT Ξ] [Nonempty P]
    (Q : Ξ → (Ξ → P) → P → Prop)
    (hQ : ∀ ξ c c' p, (∀ ζ < ξ, c ζ = c' ζ) → Q ξ c p → Q ξ c' p)
    (h : ∀ ξ c, (∀ ζ < ξ, Q ζ c (c ζ)) → ∃ p, Q ξ c p) : ∃ c : Ξ → P, ∀ ξ, Q ξ c (c ξ) := by
  classical
  let F : ∀ ξ : Ξ, (∀ ζ, ζ < ξ → P) → P := fun ξ prev ↦
    Classical.epsilon (Q ξ fun ζ ↦ if h : ζ < ξ then prev ζ h else Classical.arbitrary P)
  let c : Ξ → P := (wellFounded_lt (α := Ξ)).fix F
  have hc (ξ : Ξ) : c ξ =
      Classical.epsilon (Q ξ fun ζ ↦ if ζ < ξ then c ζ else Classical.arbitrary P) := by
    have := (wellFounded_lt (α := Ξ)).fix_eq F ξ
    simpa [F, c] using this
  refine ⟨c, fun ξ ↦ ?_⟩
  induction ξ using (wellFounded_lt (α := Ξ)).induction with
  | _ ξ ih =>
    obtain ⟨p, hp⟩ := h ξ c ih
    have h₁ := Classical.epsilon_spec
      (p := Q ξ fun ζ ↦ if ζ < ξ then c ζ else Classical.arbitrary P)
      ⟨p, hQ ξ _ _ p (fun ζ hζ ↦ (ite_eq_left hζ).symm) hp⟩
    rw [← hc ξ] at h₁
    exact hQ ξ _ _ _ (fun ζ hζ ↦ ite_eq_left hζ) h₁

/-! ### The set -/

/-- The iterated power sets of the real line. -/
private def B : ℕ → Type
  | 0 => Set ℝ
  | n + 1 => Set (B n)

private abbrev X : Type := Σ n, B n

private theorem mk_B_lt (n : ℕ) : #(B n) < #X := by
  have h : #(B n) < #(B (n + 1)) := by
    change #(B n) < #(Set (B n))
    rw [mk_set]
    exact cantor _
  exact h.trans_le (mk_le_of_injective (f := fun b ↦ (⟨n + 1, b⟩ : X)) sigma_mk_injective)

private theorem two_pow_lt : 2 ^ 𝔠 < #X := by
  have h : #(B 0) = 2 ^ 𝔠 := by
    change #(Set ℝ) = _
    rw [mk_set, mk_real]
  exact h ▸ mk_B_lt 0

private theorem continuum_lt : 𝔠 < #X := (cantor 𝔠).trans two_pow_lt
private theorem aleph0_lt : ℵ₀ < #X := aleph0_lt_continuum.trans continuum_lt
private theorem aleph0_le_set : ℵ₀ ≤ #(Set X) := aleph0_lt.le.trans (by
  rw [mk_set]
  exact (cantor _).le)

private instance : Uncountable X := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt

private theorem mk_set_le : #(Set X) ≤ #(ℕ → X) := by
  let part (S : Set X) (n : ℕ) : B (n + 1) := (Sigma.mk n ⁻¹' S : Set (B n))
  refine mk_le_of_injective (f := fun (S : Set X) n ↦ (⟨n + 1, part S n⟩ : X)) fun S T h ↦ ?_
  ext ⟨n, b⟩
  have h₁ : (Sigma.mk n ⁻¹' S : Set (B n)) = Sigma.mk n ⁻¹' T :=
    sigma_mk_injective (β := B) (i := n + 1) (a₁ := part S n) (a₂ := part T n) (congrFun h n)
  exact iff_of_eq (congrArg (b ∈ ·) h₁)

private theorem exists_pack : Nonempty ((X × X × ℕ) ⊕ unitInterval ↪ X) := by
  rw [← Cardinal.le_def, mk_sum, mk_prod, mk_prod]
  simp only [lift_id, mk_eq_aleph0]
  have h₁ : #unitInterval ≤ #X :=
    ((mk_subtype_le _).trans mk_real.le).trans continuum_lt.le
  have h₂ : #X * #X = #X := mul_eq_self aleph0_lt.le
  calc #X * (#X * ℵ₀) + #unitInterval ≤ #X * (#X * #X) + #X :=
        add_le_add (mul_le_mul' le_rfl (mul_le_mul' le_rfl aleph0_lt.le)) h₁
    _ = #X := by rw [h₂, h₂, add_eq_self aleph0_lt.le]

private noncomputable def pack : (X × X × ℕ) ⊕ unitInterval ↪ X := exists_pack.some

/-- The copy of the interval. -/
private noncomputable def j (t : unitInterval) : X := pack (.inr t)

/-- The lines through `b`. -/
private noncomputable def pencil (p : X × X) : Set X :=
  insert p.1 (range fun n : ℕ ↦ pack (.inl (p.1, p.2, n)))

private theorem countable_pencil (p : X × X) : (pencil p).Countable :=
  (countable_range _).insert _

private theorem infinite_pencil (p : X × X) : (pencil p).Infinite :=
  (infinite_range_of_injective fun m n h ↦ by simpa using pack.injective h).mono
    (subset_insert _ _)

private theorem pencil_inter {p p' : X × X} (h : p ≠ p') : (pencil p ∩ pencil p').Finite := by
  refine (toFinite {p.1, p'.1}).subset ?_
  rintro x ⟨rfl | ⟨n, rfl⟩, hx⟩
  · exact Or.inl rfl
  · rcases hx with hx | ⟨m, hx⟩
    · exact Or.inr hx
    · have := pack.injective hx
      simp only [Sum.inl.injEq, Prod.mk.injEq] at this
      exact (h (Prod.ext this.1.symm this.2.1.symm)).elim

private theorem pencil_inter_j (p : X × X) : (pencil p ∩ range j).Finite := by
  refine (finite_singleton p.1).subset ?_
  rintro x ⟨rfl | ⟨n, rfl⟩, t, hx⟩
  · rfl
  · exact (Sum.inr_ne_inl (pack.injective hx)).elim

/-! ### Almost disjoint sets on which a map is injective -/

private theorem fibre_le {r : X → X} (hf : ∀ a, (r ⁻¹' {a}).Countable) (a : X) :
    #(r ⁻¹' {a}) ≤ ℵ₀ := le_aleph0_iff_set_countable.2 (hf a)

private theorem exists_free {r : X → X} (hf : ∀ a, (r ⁻¹' {a}).Countable) {Y : Set X}
    (hY : #X ≤ #Y) (hr : ∀ y ∈ Y, r y ≠ y) : ∃ Z ⊆ Y, #X ≤ #Z ∧ InjOn r Z ∧
      ∀ y ∈ Z, ∀ z ∈ Z, y ≠ r z := by
  obtain ⟨Z, hZ⟩ := zorn_subset {Z : Set X | Z ⊆ Y ∧ ∀ y ∈ Z, ∀ z ∈ Z, (y ≠ z → r y ≠ r z) ∧
      y ≠ r z} fun c hc hch ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun Z hZ ↦ (hc hZ).1, ?_⟩, fun Z hZ ↦ subset_sUnion_of_mem hZ⟩
    rintro y ⟨Z, hZ, hy⟩ z ⟨Z', hZ', hz⟩
    rcases hch.total hZ hZ' with h | h
    · exact (hc hZ').2 y (h hy) z hz
    · exact (hc hZ).2 y hy z (h hz)
  refine ⟨Z, hZ.prop.1, ?_, fun y hy z hz h ↦ by_contra fun hne ↦ (hZ.prop.2 y hy z hz).1 hne h,
    fun y hy z hz ↦ (hZ.prop.2 y hy z hz).2⟩
  by_contra hlt
  rw [not_le] at hlt
  have hi : #(r '' Z) < #X := mk_image_le.trans_lt hlt
  refine (hY.trans (mk_le_mk_of_subset (?_ : Y ⊆ (Z ∪ ⋃ a ∈ r '' Z, r ⁻¹' {a}) ∪
    (r '' Z ∪ ⋃ a ∈ Z, r ⁻¹' {a})))).not_gt (union_lt aleph0_lt.le
      (union_lt aleph0_lt.le hlt (biUnion_lt aleph0_lt.le aleph0_lt hi fun a _ ↦ fibre_le hf a))
      (union_lt aleph0_lt.le hi (biUnion_lt aleph0_lt.le aleph0_lt hlt fun a _ ↦ fibre_le hf a)))
  intro y hy
  by_contra h
  simp only [mem_union, not_or, mem_iUnion, not_exists] at h
  obtain ⟨⟨h₁, h₂⟩, h₃, h₄⟩ := h
  refine h₁ (hZ.le_of_ge (y := insert y Z) ⟨insert_subset hy hZ.prop.1, ?_⟩ (subset_insert _ _)
    (mem_insert _ _))
  have ha (z) (hz : z ∈ Z) : r y ≠ r z := fun h ↦ h₂ (r z) (mem_image_of_mem _ hz) h
  rintro x (rfl | hx) z (rfl | hz)
  · exact ⟨fun h ↦ (h rfl).elim, (hr _ hy).symm⟩
  · exact ⟨fun _ ↦ ha z hz, fun h ↦ h₃ ⟨z, hz, h.symm⟩⟩
  · exact ⟨fun _ ↦ (ha x hx).symm, fun h ↦ h₄ x hx h.symm⟩
  · exact hZ.prop.2 x hx z hz

private def pre (η : ℕ → X) (n : ℕ) : List X := (List.range n).map η

private theorem pre_eq {η θ : ℕ → X} {m n : ℕ} (h : pre η m = pre θ n) :
    m = n ∧ ∀ i < m, η i = θ i := by
  have h₁ : m = n := by simpa [pre] using congrArg List.length h
  subst h₁
  exact ⟨rfl, fun i hi ↦ List.map_inj_left.1 h i (List.mem_range.2 hi)⟩

/-- The set given by the finite beginnings of a sequence. -/
private def branch (g : List X → X) (η : ℕ → X) : Set X := range fun n ↦ g (pre η n)

private theorem infinite_branch {g : List X → X} (hg : Function.Injective g) (η : ℕ → X) :
    (branch g η).Infinite := infinite_range_of_injective fun _ _ h ↦ (pre_eq (hg h)).1

/-- A countable set has an infinite intersection with at most continuum many of the sets. -/
private theorem few_branches {g : List X → X} (hg : Function.Injective g) {F : Set X}
    (hF : F.Countable) : #{η | (F ∩ branch g η).Infinite} ≤ 𝔠 := by
  have hinj : Function.Injective fun η : {η | (F ∩ branch g η).Infinite} ↦
      ({x | x.val ∈ branch g η.val} : Set F) := by
    rintro ⟨η, hη⟩ ⟨θ, hθ⟩ h
    refine Subtype.ext (funext fun m ↦ ?_)
    obtain ⟨x, ⟨hxF, n, hn⟩, hx⟩ :=
      (hη.sdiff ((finite_Iic m).image fun n ↦ g (pre η n))).nonempty
    have h' : ({x | x.val ∈ branch g η} : Set F) = {x | x.val ∈ branch g θ} := h
    have hx' : (⟨x, hxF⟩ : F) ∈ ({x | x.val ∈ branch g θ} : Set F) := h' ▸ ⟨n, hn⟩
    obtain ⟨k, hk⟩ := hx'
    refine (pre_eq (hg (hn.trans hk.symm))).2 m (not_le.1 fun hnm ↦ hx ⟨n, hnm, hn⟩)
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.2 hF)

/-- The maps to be considered. -/
private def Good (r : X → X) : Prop :=
  (∀ a, (r ⁻¹' {a}).Countable) ∧ #X ≤ #{x | r x ≠ x}

/-- The set chosen for a map, given the earlier sets. -/
private structure Chosen (r : X → X) (𝓕 : Set (Set X)) (C : Set X) : Prop where
  countable : C.Countable
  infinite : C.Infinite
  image_infinite : (r '' C).Infinite
  disjoint : Disjoint (r '' C) C
  disjoint_j : Disjoint (r '' C) (range j)
  finite : ∀ F ∈ 𝓕, (F ∩ C).Finite
  finite_image : ∀ F ∈ 𝓕, (F ∩ r '' C).Finite

private theorem exists_chosen {r : X → X} (hr : Good r) {𝓕 : Set (Set X)} (h𝓕 : #𝓕 < #(Set X))
    (hc : ∀ F ∈ 𝓕, F.Countable) : ∃ C, Chosen r 𝓕 C := by
  obtain ⟨Z, hZ, hZc, hZi, hZd⟩ := exists_free hr.1
    (Y := {x | r x ≠ x} \ ⋃ a ∈ range j, r ⁻¹' {a}) (by
      by_contra hlt
      rw [not_le] at hlt
      refine hr.2.not_gt ((mk_le_mk_of_subset ?_).trans_lt (union_lt aleph0_lt.le hlt
        (biUnion_lt aleph0_lt.le aleph0_lt (S := range j) (A := fun a ↦ r ⁻¹' {a}) ?_
          fun a _ ↦ fibre_le hr.1 a)))
      · intro x hx
        by_cases h : x ∈ ⋃ a ∈ range j, r ⁻¹' {a}
        · exact Or.inr h
        · exact Or.inl ⟨hx, h⟩
      · exact mk_range_le.trans_lt (((mk_subtype_le _).trans mk_real.le).trans_lt continuum_lt))
    fun y hy ↦ hy.1
  obtain ⟨e⟩ : Nonempty (List X ↪ Z) := by
    rw [← Cardinal.le_def, mk_list_eq_mk]
    exact hZc
  set g : List X → X := fun s ↦ (e s : X)
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  have hrg : Function.Injective (r ∘ g) := fun s t h ↦ hg (hZi (e s).property (e t).property h)
  have himage (η : ℕ → X) : r '' branch g η = branch (r ∘ g) η := (range_comp _ _).symm
  obtain ⟨η, hη⟩ : ∃ η, η ∉ ⋃ F ∈ 𝓕, ({η | (F ∩ branch g η).Infinite} ∪
      {η | (F ∩ branch (r ∘ g) η).Infinite}) := by
    by_contra h
    push Not at h
    have h₁ := biUnion_lt (A := fun F : Set X ↦ {η | (F ∩ branch g η).Infinite} ∪
      {η | (F ∩ branch (r ∘ g) η).Infinite}) aleph0_le_set (continuum_lt.trans (by
        rw [mk_set]
        exact cantor _)) h𝓕 fun F hF ↦ (mk_union_le _ _).trans
          ((add_le_add (few_branches hg (hc F hF)) (few_branches hrg (hc F hF))).trans
            continuum_add_self.le)
    rw [eq_univ_of_forall h, mk_univ] at h₁
    exact h₁.not_ge mk_set_le
  simp only [mem_iUnion, not_exists, mem_union, not_or] at hη
  have hsub : branch g η ⊆ Z := by
    rintro _ ⟨n, rfl⟩
    exact (e _).property
  refine ⟨branch g η, countable_range _, infinite_branch hg η, himage η ▸ infinite_branch hrg η,
    ?_, ?_, fun F hF ↦ not_infinite.1 (hη F hF).1, fun F hF ↦ ?_⟩
  · rw [disjoint_left]
    rintro _ ⟨y, hy, rfl⟩ hy'
    exact hZd _ (hsub hy') _ (hsub hy) rfl
  · rw [disjoint_left]
    rintro _ ⟨y, hy, rfl⟩ hy'
    exact (hZ (hsub hy)).2 (mem_iUnion₂.2 ⟨_, hy', rfl⟩)
  · rw [himage]
    exact not_infinite.1 (hη F hF).2

/-! ### The recursion -/

private abbrev Ξ : Type := (#(Set X)).ord.ToType

private theorem exists_list : Nonempty (Ξ ≃ (X → X)) := by
  rw [← Cardinal.eq, mk_ord_toType, mk_set]
  exact (power_self_eq aleph0_lt.le).symm.trans (by simp)

private noncomputable def R : Ξ ≃ (X → X) := exists_list.some

/-- The sets that have been chosen before a step. -/
private noncomputable def before (ξ : Ξ) (c : Ξ → Set X) : Set (Set X) :=
  range pencil ∪ {F | ∃ ζ < ξ, Good (R ζ) ∧ (F = c ζ ∨ F = R ζ '' c ζ)}

private theorem mk_before (ξ : Ξ) (c : Ξ → Set X) : #(before ξ c) < #(Set X) := by
  have hξ : #(Iio ξ) < #(Set X) := by
    simpa using Cardinal.mk_Iio_lt ξ (by simp)
  have hp : #(range pencil) < #(Set X) := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, mul_eq_self aleph0_lt.le, mk_set]
    exact cantor _
  refine (mk_le_mk_of_subset (?_ : _ ⊆ range pencil ∪ (c '' Iio ξ ∪
    (fun ζ ↦ R ζ '' c ζ) '' Iio ξ))).trans_lt (union_lt aleph0_le_set hp (union_lt aleph0_le_set
      (mk_image_le.trans_lt hξ) (mk_image_le.trans_lt hξ)))
  rintro F (hF | ⟨ζ, hζ, -, rfl | rfl⟩)
  · exact Or.inl hF
  · exact Or.inr (Or.inl ⟨ζ, hζ, rfl⟩)
  · exact Or.inr (Or.inr ⟨ζ, hζ, rfl⟩)

private theorem exists_choice : ∃ c : Ξ → Set X, ∀ ξ, Good (R ξ) →
    Chosen (R ξ) (before ξ c) (c ξ) := by
  refine transfinite (fun ξ c C ↦ Good (R ξ) → Chosen (R ξ) (before ξ c) C) ?_ ?_
  · intro ξ c c' p h hp hξ
    have : before ξ c = before ξ c' := by
      ext F
      refine or_congr Iff.rfl (exists_congr fun ζ ↦ and_congr_right fun hζ ↦ ?_)
      rw [h ζ hζ]
    exact this ▸ hp hξ
  · intro ξ c h
    by_cases hξ : Good (R ξ)
    · obtain ⟨C, hC⟩ := exists_chosen hξ (mk_before ξ c) (by
        rintro F (⟨p, rfl⟩ | ⟨ζ, hζ, hg, rfl | rfl⟩)
        · exact countable_pencil p
        · exact (h ζ hζ hg).countable
        · exact (h ζ hζ hg).countable.image _)
      exact ⟨C, fun _ ↦ hC⟩
    · exact ⟨∅, fun h ↦ (hξ h).elim⟩

private noncomputable def c : Ξ → Set X := exists_choice.choose

private theorem c_spec {ξ : Ξ} (h : Good (R ξ)) : Chosen (R ξ) (before ξ c) (c ξ) :=
  exists_choice.choose_spec ξ h

/-- The lines. -/
private noncomputable def lines : Set (Set X) :=
  range pencil ∪ {F | ∃ ξ, Good (R ξ) ∧ F = R ξ '' c ξ}

private theorem isLines : LineTopology.IsLines lines where
  infinite := by
    rintro L (⟨p, rfl⟩ | ⟨ξ, hξ, rfl⟩)
    · exact infinite_pencil p
    · exact (c_spec hξ).image_infinite
  countable := by
    rintro L (⟨p, rfl⟩ | ⟨ξ, hξ, rfl⟩)
    · exact countable_pencil p
    · exact (c_spec hξ).countable.image _
  finite := by
    rintro L (⟨p, rfl⟩ | ⟨ξ, hξ, rfl⟩) M (⟨p', rfl⟩ | ⟨ζ, hζ, rfl⟩) hne
    · exact pencil_inter fun h ↦ hne (congrArg pencil h)
    · exact (c_spec hζ).finite_image _ (Or.inl ⟨p, rfl⟩)
    · rw [inter_comm]
      exact (c_spec hξ).finite_image _ (Or.inl ⟨p', rfl⟩)
    · rcases lt_trichotomy ξ ζ with h | rfl | h
      · exact (c_spec hζ).finite_image _ (Or.inr ⟨ξ, h, hξ, Or.inr rfl⟩)
      · exact (hne rfl).elim
      · rw [inter_comm]
        exact (c_spec hξ).finite_image _ (Or.inr ⟨ζ, h, hζ, Or.inr rfl⟩)

private theorem exists_spread {r : X → X} (hr : Good r) : ∃ C : Set X, C.Infinite ∧
    (∀ L ∈ lines, (L ∩ C).Finite) ∧ ∃ D ∈ lines, MapsTo r C D := by
  obtain ⟨ξ, rfl⟩ := R.surjective r
  refine ⟨c ξ, (c_spec hr).infinite, ?_, _, Or.inr ⟨ξ, hr, rfl⟩, mapsTo_image _ _⟩
  rintro L (⟨p, rfl⟩ | ⟨ζ, hζ, rfl⟩)
  · exact (c_spec hr).finite _ (Or.inl ⟨p, rfl⟩)
  · rcases lt_trichotomy ζ ξ with h | rfl | h
    · exact (c_spec hr).finite _ (Or.inr ⟨ζ, h, hζ, Or.inr rfl⟩)
    · rw [(c_spec hr).disjoint.inter_eq]
      exact finite_empty
    · rw [inter_comm]
      exact (c_spec hζ).finite_image _ (Or.inr ⟨ξ, h, hr, Or.inl rfl⟩)

private theorem rich : LineTopology.Rich lines where
  spread r h₁ h₂ := exists_spread ⟨h₁, h₂⟩
  pencil b a Y hY hab := by
    by_contra h
    push Not at h
    have h' (i : X) : ∃ x ∈ insert a Y, ∃ n, pack (.inl (b, i, n)) = x := by
      by_cases ha : a ∈ pencil (b, i)
      · obtain ⟨n, hn⟩ := ha.resolve_left hab
        exact ⟨a, mem_insert _ _, n, hn⟩
      · obtain ⟨x, hx, hxb, hxY⟩ := h _ (Or.inl ⟨(b, i), rfl⟩) (mem_insert _ _) ha
        obtain ⟨n, hn⟩ := hx.resolve_left hxb
        exact ⟨x, mem_insert_of_mem _ hxY, n, hn⟩
    choose f hf n hn using h'
    have hinj : Function.Injective fun i ↦ (⟨f i, hf i⟩ : (insert a Y : Set X)) := fun i k h ↦ by
      have h₁ : f i = f k := congrArg Subtype.val h
      have := pack.injective ((hn i).trans (h₁.trans (hn k).symm))
      simp only [Sum.inl.injEq, Prod.mk.injEq] at this
      exact this.2.1
    refine (mk_le_of_injective hinj).not_gt ?_
    rw [insert_eq]
    exact union_lt aleph0_lt.le (by simpa using one_lt_aleph0.trans aleph0_lt) hY

/-- An injective map without fixed points. -/
private theorem exists_good : ∃ r : X → X, Good r := by
  classical
  have h (x : X) : ∃ n, pack (.inl (x, x, n)) ≠ x := by
    by_contra h
    push Not at h
    simpa using pack.injective ((h 0).trans (h 1).symm)
  choose n hn using h
  have hinj : Function.Injective fun x ↦ pack (.inl (x, x, n x)) := fun x y h ↦ by
    have := pack.injective h
    simp only [Sum.inl.injEq, Prod.mk.injEq] at this
    exact this.1
  refine ⟨_, fun a ↦ ((countable_singleton a).preimage hinj), ?_⟩
  rw [eq_univ_of_forall (s := {x | pack (.inl (x, x, n x)) ≠ x}) hn, mk_univ]

open FrontierMined in
/-- A separable space with more than `2 ^ 𝔠` points in which every retract is closed. -/
theorem op11382 : RankedTriple0562 := by
  obtain ⟨r, hr⟩ := exists_good
  obtain ⟨C, hC, hCL, -⟩ := exists_spread hr
  exact ⟨X, LineTopology.lineTopology isLines, two_pow_lt.not_ge,
    LineTopology.closedRetracts isLines rich, LineTopology.separableSpace isLines hC hCL⟩

open FrontierMined in
/-- A hereditarily Lindelöf space with more than `𝔠` points in which every retract is closed. -/
theorem op11424 : RankedTriple0683 :=
  ⟨X, LineTopology.lineTopology isLines, continuum_lt.not_ge,
    LineTopology.closedRetracts isLines rich, LineTopology.hereditarilyLindelofSpace isLines⟩

open FrontierMined in
/-- An extremally disconnected space with closed retracts can have a path that is not constant. -/
theorem op11477 : RankedTriple0887 := by
  refine ⟨X, LineTopology.lineTopology isLines, LineTopology.closedRetracts isLines rich,
    LineTopology.extremallyDisconnected isLines,
    LineTopology.not_totallyPathDisconnectedSpace isLines (j := j)
      (fun s t h ↦ Sum.inr_injective (pack.injective h)) ?_⟩
  rintro L (⟨p, rfl⟩ | ⟨ξ, hξ, rfl⟩)
  · exact pencil_inter_j p
  · rw [(c_spec hξ).disjoint_j.inter_eq]
    exact finite_empty

end TopologyByExample.OpenProblems.Resolved.LineFamily
