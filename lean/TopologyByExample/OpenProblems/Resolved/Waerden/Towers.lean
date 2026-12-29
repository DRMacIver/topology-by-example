/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Cubes
public import TopologyByExample.Spaces.OmegaOne

/-!
# Ultrafilters with a fixed coordinate for diagonalization

Almost inclusion means inclusion off boundedly many values of a
distinguished coordinate. A tower of length ℵ₁ decreasing in this order
can decide all subsets and thin all natural-valued functions under CH.
The resulting ultrafilter itself has lower bounds in this order for
countable descending chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal

/-- A set omitting arithmetic progressions of some positive length. -/
def Sparse (A : Set ℕ) : Prop := ∃ m, 0 < m ∧ Avoid m A

/-- Inclusion above some fixed height for the function `h`. -/
def Almost (h : ℕ → ℕ) (A B : Set ℕ) : Prop :=
  ∃ n, ∀ x ∈ A, n ≤ h x → x ∈ B

variable {h : ℕ → ℕ} {A B D : Set ℕ}

theorem Almost.of_subset (hs : A ⊆ B) : Almost h A B :=
  ⟨0, fun _ hx _ ↦ hs hx⟩

theorem Almost.trans (ha : Almost h A B) (hb : Almost h B D) : Almost h A D := by
  obtain ⟨m, hm⟩ := ha
  obtain ⟨n, hn⟩ := hb
  exact ⟨max m n, fun x hx ht ↦ hn x (hm x hx (max_le_iff.mp ht).1) (max_le_iff.mp ht).2⟩

theorem Almost.inter (ha : Almost h A B) (hb : Almost h A D) : Almost h A (B ∩ D) := by
  obtain ⟨m, hm⟩ := ha
  obtain ⟨n, hn⟩ := hb
  exact ⟨max m n, fun x hx ht ↦ ⟨hm x hx (max_le_iff.mp ht).1, hn x hx (max_le_iff.mp ht).2⟩⟩

/-- Each decreasing sequence of positive sets has a positive almost lower bound. -/
def Diagonal (h : ℕ → ℕ) (P : Set ℕ → Prop) : Prop :=
  ∀ s : ℕ → Set ℕ, Antitone s → (∀ n, P (s n)) → ∃ D, P D ∧ ∀ n, Almost h D (s n)

/-- Conditions on the positive sets used to build an ideal ultrafilter under CH. -/
structure System (h : ℕ → ℕ) (P : Set ℕ → Prop) : Prop where
  full : P univ
  nonempty : ∀ {A}, P A → A.Nonempty
  mono : ∀ {A B}, P A → Almost h A B → P B
  split : ∀ {A}, P A → ∀ B, P (A ∩ B) ∨ P (A ∩ Bᶜ)
  diagonal : Diagonal h P
  thin : ∀ {A}, P A → ∀ f : ℕ → ℕ, ∃ B ⊆ A, P B ∧ Sparse (f '' B)

/-- A van der Waerden ideal ultrafilter with an additional diagonal property. -/
structure Stage (h : ℕ → ℕ) (u : Ultrafilter ℕ) : Prop where
  tends : ∀ n, ∀ᶠ x in u, n ≤ h x
  diagonal : Diagonal h (· ∈ (u : Filter ℕ))
  thin : ∀ f : ℕ → ℕ, ∃ A ∈ (u : Filter ℕ), Sparse (f '' A)

variable {P : Set ℕ → Prop}

private theorem System.lower (s : System h P) {J : Type} [LinearOrder J] [Countable J]
    (a : J → Set ℕ) (hp : ∀ j, P (a j))
    (ha : ∀ i j, i < j → Almost h (a j) (a i)) :
    ∃ D, P D ∧ ∀ j, Almost h D (a j) := by
  cases isEmpty_or_nonempty J with
  | inl he => exact ⟨univ, s.full, isEmptyElim⟩
  | inr hn =>
    obtain ⟨e, he⟩ := exists_surjective_nat J
    let b (n : ℕ) := {x | ∀ i ≤ n, x ∈ a (e i)}
    have hb : Antitone b := fun i j hij _ hx t ht ↦ hx t (ht.trans hij)
    have hp' (n) : P (b n) := by
      obtain ⟨j, hj⟩ := ((finite_Iic n).image e).bddAbove
      apply s.mono (hp j)
      have hm (i) (hi : i ≤ n) : Almost h (a j) (a (e i)) := by
        rcases (hj (mem_image_of_mem e (show i ∈ Iic n from hi))).eq_or_lt with h | h
        · exact .of_subset (by rw [h])
        · exact ha _ _ h
      choose! t ht using hm
      obtain ⟨m, hm⟩ := ((finite_Iic n).image t).bddAbove
      exact ⟨m, fun x hx hx' i hi ↦ ht i hi x hx
        ((hm (mem_image_of_mem t (show i ∈ Iic n from hi))).trans hx')⟩
    obtain ⟨D, hD, hsub⟩ := s.diagonal b hb hp'
    refine ⟨D, hD, ?_⟩
    intro j
    obtain ⟨i, rfl⟩ := he j
    exact (hsub i).trans (.of_subset fun _ hx ↦ hx i le_rfl)

private theorem index_card : #OmegaOne = ℵ₁ := by
  have he := Cardinal.lift_mk_eq'.mpr ⟨OmegaOne.mk.symm.toEquiv⟩
  rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at he
  exact Cardinal.lift_injective (show Cardinal.lift.{1,0} #OmegaOne =
    Cardinal.lift.{1,0} (ℵ₁ : Cardinal.{0}) from he)

theorem System.build_extra (s : System h P) (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (R : (ℕ → ℕ) → Set ℕ → Prop)
    (hr : ∀ {A}, P A → ∀ f : ℕ → ℕ, ∃ B ⊆ A, P B ∧ R f B) :
    ∃ u, Stage h u ∧ (∀ A ∈ (u : Filter ℕ), P A) ∧ ∀ f, ∃ B ∈ (u : Filter ℕ), R f B := by
  classical
  have hc : #OmegaOne = #(Set ℕ × (ℕ → ℕ)) := by
    simp only [index_card, mk_prod, mk_set, mk_arrow, lift_id, mk_nat,
      two_power_aleph0, aleph0_power_aleph0, ch, mul_eq_self aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  let ok (i : OmegaOne) (prev : Iio i → Set ℕ) (A : Set ℕ) :=
    P A ∧ (∀ j, Almost h A (prev j)) ∧
      (A ⊆ (e i).1 ∨ A ⊆ (e i).1ᶜ) ∧ Sparse ((e i).2 '' A) ∧ R (e i).2 A
  let step (i : OmegaOne) (prev : ∀ j < i, Set ℕ) : Set ℕ :=
    if h : ∃ A, ok i (fun j ↦ prev j j.prop) A then h.choose else univ
  let a : OmegaOne → Set ℕ := WellFoundedLT.fix step
  have he (i) : a i = step i (fun j _ ↦ a j) := by
    conv_lhs => unfold a; rw [WellFoundedLT.fix_eq]
  have hall (i) : ok i (fun j ↦ a j) (a i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
      obtain ⟨D, hD, hlo⟩ := s.lower (fun j : Iio i ↦ a j)
        (fun j ↦ (ih j j.prop).1)
        (fun j l hj ↦ (ih l l.prop).2.1 ⟨j, hj⟩)
      have hex : ∃ A, ok i (fun j ↦ a j) A := by
        have h₁ : ∃ B ⊆ D, P B ∧ (B ⊆ (e i).1 ∨ B ⊆ (e i).1ᶜ) := by
          rcases s.split hD (e i).1 with hb | hb
          · exact ⟨_, inter_subset_left, hb, .inl inter_subset_right⟩
          · exact ⟨_, inter_subset_left, hb, .inr inter_subset_right⟩
        obtain ⟨B, hb, hpb, hbs⟩ := h₁
        obtain ⟨A, ha, hpa, has⟩ := s.thin hpb (e i).2
        obtain ⟨C, hc, hpc, hcr⟩ := hr hpa (e i).2
        obtain ⟨m, hm, hma⟩ := has
        exact ⟨C, hpc, fun j ↦ (Almost.of_subset (hc.trans (ha.trans hb))).trans (hlo j),
          hbs.imp (hc.trans ha).trans (hc.trans ha).trans,
          ⟨m, hm, fun _ hu ht ↦ hma _ hu fun i ↦ image_mono hc (ht i)⟩, hcr⟩
      rw [he]
      unfold step
      rw [dite_eq_left hex]
      exact hex.choose_spec
  have hle {i j} (hij : i ≤ j) : Almost h (a j) (a i) := by
    rcases hij.eq_or_lt with rfl | hlt
    · exact .of_subset Subset.rfl
    · exact (hall j).2.1 ⟨i, hlt⟩
  let F : Filter ℕ := {
    sets := {A | ∃ i, Almost h (a i) A}
    univ_sets := ⟨⊥, .of_subset (subset_univ _)⟩
    sets_of_superset := fun ⟨i, hi⟩ hs ↦ ⟨i, hi.trans (.of_subset hs)⟩
    inter_sets := fun ⟨i, hi⟩ ⟨j, hj⟩ ↦ ⟨max i j,
      ((hle (le_max_left ..)).trans hi).inter ((hle (le_max_right ..)).trans hj)⟩ }
  have hpos : ∀ A ∈ F, P A := by
    rintro A ⟨i, hi⟩
    exact s.mono (hall i).1 hi
  have : F.NeBot := ⟨fun hf ↦ (s.nonempty (hpos ∅ (by rw [hf]; trivial))).ne_empty rfl⟩
  obtain ⟨u, hu⟩ := F.exists_ultrafilter_le
  have heq : (u : Filter ℕ) = F := by
    apply le_antisymm hu
    intro A hA
    obtain ⟨i, hi⟩ := e.surjective (A, id)
    have ht := (hall i).2.2.1
    rw [hi] at ht
    rcases ht with h₁ | h₂
    · exact ⟨i, .of_subset h₁⟩
    · obtain ⟨x, hx, hc⟩ := Filter.nonempty_of_mem
        (inter_mem hA (hu (show Aᶜ ∈ F from ⟨i, .of_subset h₂⟩)))
      exact (hc hx).elim
  have hf (f : ℕ → ℕ) :
      ∃ B ∈ (u : Filter ℕ), Sparse (f '' B) ∧ R f B := by
    obtain ⟨i, hi⟩ := e.surjective (univ, f)
    have ht := (hall i).2.2.2
    rw [hi] at ht
    exact ⟨a i, hu (show a i ∈ F from ⟨i, .of_subset Subset.rfl⟩), ht⟩
  refine ⟨u, ⟨fun n ↦ hu (show {x | n ≤ h x} ∈ F from ⟨⊥, n, fun _ _ hx ↦ hx⟩),
    ?_, ?_⟩, by rwa [heq], ?_⟩
  · intro b _ hb
    rw [heq] at hb ⊢
    choose i hi using (show ∀ n, ∃ j, Almost h (a j) (b n) from hb)
    obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
    exact ⟨a j, ⟨j, .of_subset Subset.rfl⟩, fun n ↦
      (hle (hj (mem_range_self n))).trans (hi n)⟩
  · intro f
    obtain ⟨B, hb, hs, _⟩ := hf f
    exact ⟨B, hb, hs⟩
  · intro f
    obtain ⟨B, hb, _, hr⟩ := hf f
    exact ⟨B, hb, hr⟩

theorem System.build (s : System h P) (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ u, Stage h u ∧ ∀ A ∈ (u : Filter ℕ), P A := by
  obtain ⟨u, hu, hp, _⟩ := s.build_extra ch (fun _ _ ↦ True)
    (fun ha _ ↦ ⟨_, Subset.rfl, ha, trivial⟩)
  exact ⟨u, hu, hp⟩

variable {u : Ultrafilter ℕ}

theorem Stage.up (su : Stage h u) (hA : A ∈ (u : Filter ℕ)) (hAB : Almost h A B) :
    B ∈ (u : Filter ℕ) := by
  obtain ⟨n, hn⟩ := hAB
  filter_upwards [hA, su.tends n] with x hx ht
  exact hn x hx ht

/-- One choice of cutoffs serves countably many measures. Membership in a
projected set at a point only needs the slice of the original set with
the matching value of the distinguished coordinate. -/
theorem simultaneous (g : ℕ → ℕ) (u : ℕ → Ultrafilter ℕ) (h : ℕ → ℕ → ℕ)
    (su : ∀ i, Stage (h i) (u i)) (p : ℕ → Set ℕ → Set ℕ)
    (locality : ∀ i A B x, x ∈ p i A →
      (∀ y ∈ A, g y = h i x → y ∈ B) → x ∈ p i B)
    (a : ℕ → Set ℕ) (hp : ∀ n i, i ≤ n → p i (a n) ∈ (u i : Filter ℕ)) :
    ∃ q : ℕ → ℕ, (∀ n, ∃ M, ∀ x ≥ M, n ≤ q x) ∧
      ∀ i, p i {y | y ∈ a (q (g y))} ∈ (u i : Filter ℕ) := by
  have hd (i) : ∃ D ∈ (u i : Filter ℕ),
      ∀ n, Almost (h i) D (p i (a (max i n))) := by
    let L (n : ℕ) := {x | ∀ j ≤ n, x ∈ p i (a (max i j))}
    have hl (n) : L n ∈ (u i : Filter ℕ) := by
      change ∀ᶠ x in (u i), ∀ j ≤ n, x ∈ p i (a (max i j))
      exact (eventually_all_finite (finite_Iic n)).mpr fun j _ ↦ hp _ i (le_max_left ..)
    obtain ⟨D, hd, hlow⟩ := (su i).diagonal L
      (fun _ _ hmn _ hx j hj ↦ hx j (hj.trans hmn)) hl
    exact ⟨D, hd, fun n ↦ (hlow n).trans (.of_subset fun _ hx ↦ hx n le_rfl)⟩
  choose D hD hlow using hd
  choose t ht using (show ∀ i n, ∃ m, ∀ x ∈ D i, m ≤ h i x → x ∈ p i (a (max i n)) from hlow)
  have hb (n) : ∃ m, n ≤ m ∧ ∀ i ≤ n, t i n ≤ m := by
    obtain ⟨m, hm⟩ := ((finite_Iic n).image (t · n)).bddAbove
    exact ⟨max n m, le_max_left .., fun i hi ↦
      (hm (mem_image_of_mem (t · n) (show i ∈ Iic n from hi))).trans (le_max_right ..)⟩
  choose b hb hbt using hb
  let q (x : ℕ) := Nat.findGreatest (fun n ↦ b n ≤ x) x
  refine ⟨q, fun n ↦ ⟨b n, fun x hx ↦ Nat.le_findGreatest ((hb n).trans hx) hx⟩, ?_⟩
  intro i
  apply (su i).up (hD i)
  refine ⟨b i, fun x hx hi ↦ ?_⟩
  let n := Nat.findGreatest (fun n ↦ b n ≤ h i x) (h i x)
  have hni : i ≤ n := Nat.le_findGreatest (hb i |>.trans hi) hi
  have hbn : b n ≤ h i x :=
    Nat.findGreatest_spec (P := fun j ↦ b j ≤ h i x) (hb i |>.trans hi) hi
  apply locality i _ _ x (ht i n x hx ((hbt n i hni).trans hbn))
  intro y hy hy'
  change y ∈ a (q (g y))
  rw [hy']
  rwa [max_eq_right hni] at hy

theorem diagonal_projections (g : ℕ → ℕ) (u : ℕ → Ultrafilter ℕ) (h : ℕ → ℕ → ℕ)
    (su : ∀ i, Stage (h i) (u i)) (p : ℕ → Set ℕ → Set ℕ)
    (locality : ∀ i A B x, x ∈ p i A →
      (∀ y ∈ A, g y = h i x → y ∈ B) → x ∈ p i B) :
    Diagonal g (fun A ↦ ∀ i, p i A ∈ (u i : Filter ℕ)) := by
  intro a ha hp
  obtain ⟨q, hq, hh⟩ := simultaneous g u h su p locality a (fun n i _ ↦ hp n i)
  refine ⟨_, hh, fun n ↦ ?_⟩
  obtain ⟨m, hm⟩ := hq n
  exact ⟨m, fun x hx ht ↦ ha (hm _ ht) hx⟩

end TopologyByExample.OpenProblems.Resolved.Waerden
