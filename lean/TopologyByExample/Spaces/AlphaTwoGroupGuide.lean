/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupBasic
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Choose

/-!
# Finite interpolation in a triangular array of vectors

For a fixed family of masks, look at the ultrafilter limits of readings
across each row, allowing the index of a reading to vary with its column.
Either many rows have identical profiles, or each selected row has a test
separating it from all sufficiently late selected rows. One common extra
test suffices to convert the latter tests to triangular pivots.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable {T : Type} [Nonempty T] [DecidableEq T]

/-- At column m use one common label and one label for each earlier row. -/
def labels (p : ℕ → ℕ → T) (a : ℕ → T) (s : Finset ℕ) (m : ℕ) : Finset T :=
  insert (a m) (s.image fun i ↦ p i m)

/-- Every test built from L can be matched on the given rows at this
column by a test using just the indicated labels. -/
def Fits (L : T → C) (x : ℕ → ℕ → V) (p : ℕ → ℕ → T) (a : ℕ → T)
    (s : Finset ℕ) (m : ℕ) : Prop :=
  ∀ c, Built L c → ∃ d, Uses L (labels p a s m) d ∧ ∀ i ∈ s, d (x i m) = c (x i m)

omit [Nonempty T] [DecidableEq T] in
private theorem interpolate (L : T → C) (x : ℕ → V) (d : ℕ → C)
    (K : Finset T) (c : C) (s : Finset ℕ) (h₁ : ∀ i ∈ s, Uses L K (d i))
    (h₂ : ∀ i ∈ s, d i (x i) = 1)
    (h₃ : ∀ i ∈ s, ∀ j ∈ s, i < j → d i (x j) = 0) :
    ∃ w, Uses L K w ∧ ∀ i ∈ s, w (x i) = c (x i) := by
  induction s using Finset.induction_on_min with
  | empty => exact ⟨0, Uses.zero, by simp⟩
  | insert k s hk ih =>
    have hm : k ∈ insert k s := Finset.mem_insert_self _ _
    have hs : s ⊆ insert k s := Finset.subset_insert _ _
    obtain ⟨w, hw, he⟩ := ih (fun i hi ↦ h₁ i (hs hi)) (fun i hi ↦ h₂ i (hs hi))
      (fun i hi j hj ↦ h₃ i (hs hi) j (hs hj))
    by_cases h : w (x k) = c (x k)
    · refine ⟨w, hw, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact h
      exact he i hi
    refine ⟨w - d k, hw.sub (h₁ k hm), fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · rw [AddMonoidHom.sub_apply, h₂ _ hm, ← eq_one (sub_ne_zero.mpr h), sub_sub_cancel]
    rw [AddMonoidHom.sub_apply, h₃ k hm i (hs hi) (hk i hi), sub_zero, he i hi]

private theorem bit_exists (u : Ultrafilter ℕ) (f : ℕ → F) :
    ∃ b : F, ∀ᶠ m in (u : Filter ℕ), f m = b := by
  rcases u.em (fun m ↦ f m = 0) with h | h
  · exact ⟨0, h⟩
  exact ⟨1, h.mono fun _ hm ↦ eq_one hm⟩

private def bit (u : Ultrafilter ℕ) (f : ℕ → F) := (bit_exists u f).choose

private theorem at_bit (u : Ultrafilter ℕ) (f : ℕ → F) :
    ∀ᶠ m in (u : Filter ℕ), f m = bit u f := (bit_exists u f).choose_spec

omit [DecidableEq T] in
private theorem agree (u : Ultrafilter ℕ) (L : T → C) (x y : ℕ → V)
    (h : ∀ p : ℕ → T, bit u (fun m ↦ L (p m) (x m)) = bit u (fun m ↦ L (p m) (y m))) :
    ∀ᶠ m in (u : Filter ℕ), ∀ t, L t (x m) = L t (y m) := by
  by_contra hn
  have hex : ∀ m, ¬ (∀ t, L t (x m) = L t (y m)) → ∃ t, L t (x m) ≠ L t (y m) :=
    fun _ ↦ not_forall.mp
  choose! p hp using hex
  obtain ⟨m, hm, hx, hy⟩ := ((Ultrafilter.eventually_not.mpr hn).and
    ((at_bit u (fun m ↦ L (p m) (x m))).and (at_bit u (fun m ↦ L (p m) (y m))))).exists
  exact hp m hm (hx.trans ((h p).trans hy.symm))

private theorem constant_profile (u : Ultrafilter ℕ) (L : T → C) (x : ℕ → ℕ → V)
    (r : ℕ) (B : Set ℕ)
    (h : ∀ i ∈ B, ∀ᶠ m in (u : Filter ℕ), ∀ t, L t (x i m) = L t (x r m)) :
    ∃ a : ℕ → T, ∀ s : Finset ℕ, (∀ i ∈ s, i ∈ B) →
      ∀ᶠ m in (u : Filter ℕ), Fits L x (fun _ ↦ a) a s m := by
  have hex (m) : ∃ t, (∀ t, L t (x r m) = 0) ∨ L t (x r m) = 1 := by
    by_cases hz : ∀ t, L t (x r m) = 0
    · exact ⟨Classical.arbitrary T, Or.inl hz⟩
    obtain ⟨t, ht⟩ := not_forall.mp hz
    exact ⟨t, Or.inr (eq_one ht)⟩
  choose a ha using hex
  refine ⟨a, fun s hs ↦ ?_⟩
  filter_upwards [(eventually_all_finset s).mpr fun i hi ↦ h i (hs i hi)] with m hm
  intro c hc
  by_cases hz : c (x r m) = 0
  · exact ⟨0, Uses.zero, fun i hi ↦ (by rw [hc.eq_of (hm i hi), hz]; rfl)⟩
  have hd := (ha m).resolve_left fun he ↦ hz (hc.zero_of he)
  refine ⟨L (a m), Uses.read (Finset.mem_insert_self _ _), fun i hi ↦ ?_⟩
  rw [hm i hi _, hd, hc.eq_of (hm i hi), eq_one hz]

omit [Nonempty T] in
private theorem differing_profiles (u : Ultrafilter ℕ) (L : T → C) (x : ℕ → ℕ → V)
    (B : Set ℕ) (pair : ℕ → ℕ → Prop) (p : ℕ → ℕ → T) (a : ℕ → T) (b : F)
    (hp : ∀ i ∈ B, ∀ᶠ m in (u : Filter ℕ), L (p i m) (x i m) ≠ b)
    (ha : ∀ i ∈ B, ∀ᶠ m in (u : Filter ℕ), L (a m) (x i m) = b)
    (hq : ∀ i j, pair i j → ∀ᶠ m in (u : Filter ℕ), L (p i m) (x j m) = b)
    (s : Finset ℕ) (hs : ∀ i ∈ s, i ∈ B)
    (ht : ∀ i ∈ s, ∀ j ∈ s, i < j → pair i j) :
    ∀ᶠ m in (u : Filter ℕ), Fits L x p a s m := by
  have hu : ∀ᶠ m in (u : Filter ℕ), ∀ i ∈ s, ∀ j ∈ s, i < j → L (p i m) (x j m) = b := by
    refine (eventually_all_finset s).mpr fun i hi ↦
      (eventually_all_finset s).mpr fun j hj ↦ ?_
    by_cases hij : i < j
    · exact (hq i j (ht i hi j hj hij)).mono fun _ hm _ ↦ hm
    exact Eventually.of_forall fun _ h ↦ (hij h).elim
  filter_upwards [(eventually_all_finset s).mpr fun i hi ↦ hp i (hs i hi),
    (eventually_all_finset s).mpr fun i hi ↦ ha i (hs i hi), hu] with m hm hn hk
  intro c _
  refine interpolate L (fun i ↦ x i m) (fun i ↦ L (p i m) - L (a m)) _ c s ?_ ?_ ?_
  · exact fun i hi ↦ (Uses.read (Finset.mem_insert_of_mem
      (Finset.mem_image.mpr ⟨i, hi, rfl⟩))).sub (Uses.read (Finset.mem_insert_self _ _))
  · intro i hi
    rw [AddMonoidHom.sub_apply, hn i hi]
    exact eq_one (sub_ne_zero.mpr (hm i hi))
  intro i hi j hj hij
  rw [AddMonoidHom.sub_apply, hn j hj, hk i hi j hj hij, sub_self]

/-- Some large family of rows, subject to pairwise requirements that
can always be met when adding a new row, admits finite interpolation on
a large set of columns for each admissible finite selection. -/
theorem guide (u : Ultrafilter ℕ) (L : T → C) (x : ℕ → ℕ → V) :
    ∃ B ∈ u, ∃ pair : ℕ → ℕ → Prop, (∀ i, ∀ᶠ j in (u : Filter ℕ), pair i j) ∧
      ∃ (p : ℕ → ℕ → T) (a : ℕ → T), ∀ s : Finset ℕ, (∀ i ∈ s, i ∈ B) →
        (∀ i ∈ s, ∀ j ∈ s, i < j → pair i j) →
        ∀ᶠ m in (u : Filter ℕ), Fits L x p a s m := by
  let v (i : ℕ) (p : ℕ → T) := bit u fun m ↦ L (p m) (x i m)
  let w (p : ℕ → T) := bit u fun i ↦ v i p
  let B := {i | v i = w}
  rcases u.mem_or_compl_mem B with h | h
  · obtain ⟨r, hr⟩ := Ultrafilter.nonempty_of_mem h
    have he (i) (hi : i ∈ B) :
        ∀ᶠ m in (u : Filter ℕ), ∀ t, L t (x i m) = L t (x r m) :=
      agree u L (x i) (x r) fun p ↦ congrFun ((show v i = w from hi).trans
        (show v r = w from hr).symm) p
    obtain ⟨a, ha⟩ := constant_profile u L x r B he
    exact ⟨B, h, fun _ _ ↦ True, fun _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ a, a, fun s hs _ ↦ ha s hs⟩
  have hex (i) (hi : i ∈ Bᶜ) : ∃ p, v i p ≠ w p :=
    by_contra fun hn ↦ hi (funext fun p ↦ by_contra fun he ↦ hn ⟨p, he⟩)
  choose! p hp using hex
  obtain ⟨b, hb⟩ := bit_exists u fun i ↦ w (p i)
  obtain ⟨r, hr⟩ := hb.exists
  let A := {i | i ∈ Bᶜ ∧ w (p i) = b ∧ v i (p r) = b}
  have ha : A ∈ u := by
    have hr' : ∀ᶠ i in (u : Filter ℕ), v i (p r) = b :=
      (at_bit u (fun i ↦ v i (p r))).mono fun _ h ↦ h.trans hr
    exact inter_mem h (hb.and hr')
  let pair (i j) := v j (p i) = w (p i)
  refine ⟨A, ha, pair, fun i ↦ at_bit u (fun j ↦ v j (p i)), p, p r, ?_⟩
  -- Pair requirements for the selected rows need the common bit b.
  intro s hs ht
  refine differing_profiles u L x A (fun i j ↦ v j (p i) = b) p (p r) b ?_ ?_ ?_ s hs ?_
  · intro i hi
    exact (at_bit u (fun m ↦ L (p i m) (x i m))).mono fun m hm h' ↦
      hp i hi.1 (hm.symm.trans (h'.trans hi.2.1.symm))
  · intro i hi
    exact (at_bit u (fun m ↦ L (p r m) (x i m))).mono fun _ hm ↦ hm.trans hi.2.2
  · exact fun i j hij ↦ (at_bit u (fun m ↦ L (p i m) (x j m))).mono fun _ hm ↦ hm.trans hij
  exact fun i hi j hj hij ↦ (show v j (p i) = w (p i) from ht i hi j hj hij).trans
    (hs i hi).2.1

end TopologyByExample.Alpha.RamseyGroup
