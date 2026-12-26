/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCardinals
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import TopologyByExample.Theorems.UniverseProperties.GroupwiseDensityBound

/-!
# Reaping below the groupwise density number

If a reaping family has fewer than `𝔤` members, then `𝔤 = 𝔡 = 𝔠`. With Shelah's theorem `𝔤 ≤ 𝔟⁺`
it follows that `𝔠 = ℵ₂` if `𝔯 = ℵ₁ < 𝔤`. These consequences are well known for ultrafilters with
fewer than `𝔤` generators. The proof given here uses only the reaping family.

An infinite set `W` of naturals cuts `ℕ` into intervals. For a groupwise dense family `G` and a
reaping family `B` with fewer than `𝔤` members there is one such `W` with the following property:
for every `b ∈ B`, the union of the intervals which are disjoint from `b` is almost contained in a
member of `G`.

## References

* S. Shelah, *Groupwise density cannot be much bigger than the unbounded number*,
  arXiv:math/0612353.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.CardinalCharacteristics

/-- The groupwise density number is uncountable. -/
theorem aleph0_lt_groupwiseDensityNumber : ℵ₀ < groupwiseDensityNumber :=
  aleph0_lt_distributivityNumber.trans_le distributivityNumber_le_groupwiseDensityNumber

/-! ### Refining a reaping family -/

/-- A reaping family generates one of the same size in which every member has, for each set `x`, a
subset in the family which is contained in `x` or disjoint from `x`. -/
private theorem exists_hereditary_reaping {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {B : Set (Set ℕ)}
    (hB : #B ≤ κ) (hinf : ∀ b ∈ B, b.Infinite) (h : ∀ x, ∃ b ∈ B, b ⊆ x ∨ Disjoint b x) :
    ∃ R : Set (Set ℕ), #R ≤ κ ∧ (∀ b ∈ R, b.Infinite) ∧ R.Nonempty ∧
      ∀ b ∈ R, ∀ x, ∃ c ∈ R, c ⊆ b ∧ (c ⊆ x ∨ Disjoint c x) := by
  classical
  let e (b : B) : ℕ → ℕ := Nat.nth (· ∈ b.val)
  have he (b : B) : Function.Injective (e b) := Nat.nth_injective (hinf _ b.property)
  have her (b : B) (n : ℕ) : e b n ∈ b.val := Nat.nth_mem_of_infinite (hinf _ b.property) n
  let φ : List B → ℕ → ℕ := List.foldr (fun b f ↦ f ∘ e b) id
  have hφ (l : List B) : Function.Injective (φ l) := by
    induction l with
    | nil => exact Function.injective_id
    | cons b l ih => exact ih.comp (he b)
  refine ⟨range fun l ↦ range (φ l), ?_, ?_, ⟨_, [], rfl⟩, ?_⟩
  · exact mk_range_le.trans ((mk_list_le_max _).trans (max_le hκ hB))
  · rintro _ ⟨l, rfl⟩
    exact infinite_range_of_injective (hφ l)
  · rintro _ ⟨l, rfl⟩ x
    obtain ⟨b, hb, hx⟩ := h (φ l ⁻¹' x)
    refine ⟨_, ⟨⟨b, hb⟩ :: l, rfl⟩, ?_, hx.imp (fun hx ↦ ?_) fun hx ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨_, rfl⟩
    · rintro _ ⟨n, rfl⟩
      exact hx (her ⟨b, hb⟩ n)
    · rw [disjoint_left]
      rintro _ ⟨n, rfl⟩ hn
      exact disjoint_left.mp hx (her ⟨b, hb⟩ n) hn

/-- Some member of such a family has only one colour, for each colouring with finitely many
colours. -/
private theorem exists_constant {R : Set (Set ℕ)}
    (hR : ∀ b ∈ R, ∀ x, ∃ c ∈ R, c ⊆ b ∧ (c ⊆ x ∨ Disjoint c x)) (hinf : ∀ b ∈ R, b.Infinite)
    (q : ℕ → ℕ) : ∀ k, ∀ b ∈ R, (∀ n ∈ b, q n < k) → ∃ c ∈ R, ∃ i < k, ∀ n ∈ c, q n = i
  | 0, b, hb, h => by
    obtain ⟨n, hn⟩ := (hinf b hb).nonempty
    exact absurd (h n hn) (Nat.not_lt_zero _)
  | k + 1, b, hb, h => by
    obtain ⟨c, hc, hcb, hx | hx⟩ := hR b hb {n | q n = k}
    · exact ⟨c, hc, k, k.lt_succ_self, hx⟩
    · obtain ⟨d, hd, i, hi, hdi⟩ := exists_constant hR hinf q k c hc fun n hn ↦
        lt_of_le_of_ne (Nat.lt_succ_iff.mp (h n (hcb hn))) (disjoint_left.mp hx hn)
      exact ⟨d, hd, i, hi.trans k.lt_succ_self, hdi⟩

/-! ### The intervals given by an infinite set -/

/-- No element of `W` separates `m` and `n`. -/
private def Same (W : Set ℕ) (m n : ℕ) : Prop := ∀ k ∈ W, k ≤ m ↔ k ≤ n

/-- The union of the intervals of `W` which are disjoint from `b`. -/
private def missed (W b : Set ℕ) : Set ℕ := {n | ∀ m ∈ b, ¬Same W m n}

/-- The sets `W` such that the union of the intervals of `W` which are disjoint from `b` is almost
contained in a member of `G`. -/
private def Good (G : Set (Set ℕ)) (b : Set ℕ) : Set (Set ℕ) :=
  {W | W.Infinite ∧ ∃ A ∈ G, (missed W b \ A).Finite}

private theorem finite_missed_sdiff {W V b : Set ℕ} (hW : W.Infinite) (hVW : (V \ W).Finite) :
    (missed V b \ missed W b).Finite := by
  obtain ⟨l, hl⟩ := hVW.bddAbove
  obtain ⟨w, hw, hlw⟩ := hW.exists_gt l
  refine (finite_Iio w).subset fun n ⟨hn, hn'⟩ ↦ ?_
  by_contra hnw
  rw [mem_Iio, not_lt] at hnw
  simp only [missed, mem_ofPred_eq, not_forall, not_not] at hn'
  obtain ⟨m, hm, hs⟩ := hn'
  refine hn m hm fun k hk ↦ ?_
  by_cases hkW : k ∈ W
  · exact hs k hkW
  · have h1 : k ≤ l := hl ⟨hk, hkW⟩
    have h2 : w ≤ m := (hs w hw).mpr hnw
    exact iff_of_true (by lia) (by lia)

/-- For an increasing sequence which begins with `0`, every natural number lies in one of its
intervals. -/
private theorem exists_index {a : ℕ → ℕ} (ha : StrictMono a) (h0 : a 0 = 0) :
    ∃ q : ℕ → ℕ, ∀ n, a (q n) ≤ n ∧ n < a (q n + 1) := by
  refine ⟨fun n ↦ Nat.findGreatest (fun j ↦ a j ≤ n) n, fun n ↦ ⟨?_, ?_⟩⟩
  · exact Nat.findGreatest_spec (P := fun j ↦ a j ≤ n) n.zero_le (h0.trans_le n.zero_le)
  · by_contra! h
    exact (Nat.lt_succ_self _).not_ge
      (Nat.le_findGreatest (P := fun j ↦ a j ≤ n) (ha.le_apply.trans h) h)

private theorem groupwiseDense_good {G : Set (Set ℕ)} (hG : GroupwiseDense G) {b : Set ℕ}
    (hb : b.Infinite) : GroupwiseDense (Good G b) := by
  refine ⟨fun _ h ↦ h.1, fun W ⟨hW, A, hA, hWA⟩ V hV hVW ↦ ⟨hV, A, hA, ?_⟩, fun f hf ↦ ?_⟩
  · refine ((finite_missed_sdiff (b := b) hW hVW).union hWA).subset fun n hn ↦ ?_
    by_cases h : n ∈ missed W b
    · exact .inr ⟨h, hn.2⟩
    · exact .inl ⟨hn.1, h⟩
  · -- Join the intervals into blocks each of which meets `b`.
    choose g hgb hg using fun n ↦ hb.exists_gt n
    let s (k : ℕ) : ℕ := (fun x ↦ g (f x) + 1)^[k] 0
    have hs (k : ℕ) : s (k + 1) = g (f (s k)) + 1 := Function.iterate_succ_apply' _ k 0
    have hsm : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ by
      rw [hs]
      exact hf.le_apply.trans_lt ((hg _).trans (Nat.lt_succ_self _))
    obtain ⟨I, hI, hmem⟩ := hG.2.2 (fun k ↦ f (s k)) (hf.comp hsm)
    obtain ⟨q, hq⟩ := exists_index hsm rfl
    have hU : (⋃ i ∈ {i | q i ∈ I}, Ico (f i) (f (i + 1))) =
        ⋃ k ∈ I, Ico (f (s k)) (f (s (k + 1))) := by
      ext n
      simp only [mem_iUnion₂, mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨i, hi, h1, h2⟩
        exact ⟨q i, hi, (hf.monotone (hq i).1).trans h1, h2.trans_le (hf.monotone (hq i).2)⟩
      · rintro ⟨k, hk, h1, h2⟩
        -- The last `i` with `f i ≤ n`.
        let i := Nat.findGreatest (fun i ↦ f i ≤ n) n
        have hin : f i ≤ n := Nat.findGreatest_spec (P := fun i ↦ f i ≤ n)
          (hf.le_apply.trans h1) h1
        have hni : n < f (i + 1) := by
          by_contra! h
          exact (Nat.lt_succ_self i).not_ge
            (Nat.le_findGreatest (P := fun i ↦ f i ≤ n) (hf.le_apply.trans h) h)
        have h3 : s k ≤ i := Nat.lt_succ_iff.mp (hf.lt_iff_lt.mp (h1.trans_lt hni))
        have h4 : i < s (k + 1) := hf.lt_iff_lt.mp (hin.trans_lt h2)
        have h5 := hsm.lt_iff_lt.mp (h3.trans_lt (hq i).2)
        have h6 := hsm.lt_iff_lt.mp ((hq i).1.trans_lt h4)
        have h7 : q i = k := by lia
        exact ⟨i, h7 ▸ hk, hin, hni⟩
    refine ⟨{i | q i ∈ I}, ?_, ?_⟩
    · refine .of_image q (hI.mono fun k hk ↦ ⟨s k, ?_, ?_⟩)
      all_goals
        have h1 := hsm.lt_iff_lt.mp (hq (s k)).2
        have h2 := hsm.le_iff_le.mp (hq (s k)).1
        have h3 : q (s k) = k := by lia
      · rwa [mem_ofPred_eq, h3]
      · exact h3
    · rw [hU]
      refine ⟨hG.1 _ hmem, _, hmem, (finite_Iio (f 0)).subset fun n ⟨hn, hnU⟩ ↦ ?_⟩
      by_contra hn0
      rw [mem_Iio, not_lt] at hn0
      -- The block of `n` contains an element of `b` and no element of the union.
      let k := Nat.findGreatest (fun k ↦ f (s k) ≤ n) n
      have hkn : f (s k) ≤ n := Nat.findGreatest_spec (P := fun k ↦ f (s k) ≤ n) n.zero_le hn0
      have hnk : n < f (s (k + 1)) := by
        by_contra! h
        exact (Nat.lt_succ_self k).not_ge (Nat.le_findGreatest (P := fun k ↦ f (s k) ≤ n)
          ((hf.comp hsm).le_apply.trans h) h)
      have hkI : k ∉ I := fun h ↦ hnU (mem_iUnion₂.mpr ⟨k, h, hkn, hnk⟩)
      refine hn _ (hgb (f (s k))) fun u hu ↦ ?_
      obtain ⟨j, hj, hj1, hj2⟩ := mem_iUnion₂.mp hu
      have hgk : g (f (s k)) < f (s (k + 1)) := by
        rw [hs]
        exact (Nat.lt_succ_self _).trans_le hf.le_apply
      rcases lt_trichotomy j k with h | rfl | h
      · have h1 : f (s (j + 1)) ≤ f (s k) := (hf.comp hsm).monotone h
        have h2 := hg (f (s k))
        exact iff_of_true (by lia) (by lia)
      · exact (hkI hj).elim
      · have h1 : f (s (k + 1)) ≤ f (s j) := (hf.comp hsm).monotone h
        exact iff_of_false (by lia) (by lia)

/-- One set serves for all members of the reaping family. -/
private theorem exists_good {G : Set (Set ℕ)} (hG : GroupwiseDense G) {R : Set (Set ℕ)}
    (hR : #R < groupwiseDensityNumber) (hinf : ∀ b ∈ R, b.Infinite) (hne : R.Nonempty) :
    ∃ W : Set ℕ, W.Infinite ∧ ∀ b ∈ R, ∃ A ∈ G, (missed W b \ A).Finite := by
  obtain ⟨W, hW⟩ := nonempty_sInter_of_lt_groupwiseDensityNumber (C := Good G '' R)
    (by rintro _ ⟨b, hb, rfl⟩; exact groupwiseDense_good hG (hinf b hb)) (mk_image_le.trans_lt hR)
  have h (b) (hb : b ∈ R) : W ∈ Good G b := hW _ (mem_image_of_mem _ hb)
  obtain ⟨b, hb⟩ := hne
  exact ⟨W, (h b hb).1, fun b hb ↦ (h b hb).2⟩

/-! ### Partitions given by a function -/

/-- An increasing function above `f`. -/
private def hull (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f + n + 1

private theorem lt_hull (f : ℕ → ℕ) (n : ℕ) : n < hull f n := by
  simp only [hull]; lia

private theorem le_hull (f : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) : f m ≤ hull f n := by
  have : f m ≤ (Finset.range (n + 1)).sup f :=
    Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le h))
  simp only [hull]; lia

/-- The iterates of `hull f`, from `0`. -/
private def cut (f : ℕ → ℕ) (j : ℕ) : ℕ := (hull f)^[j] 0

private theorem cut_succ (f : ℕ → ℕ) (j : ℕ) : cut f (j + 1) = hull f (cut f j) :=
  Function.iterate_succ_apply' _ j 0

private theorem strictMono_cut (f : ℕ → ℕ) : StrictMono (cut f) :=
  strictMono_nat_of_lt_succ fun j ↦ by rw [cut_succ]; exact lt_hull _ _

/-- The number of the interval of `n`. -/
private noncomputable def index (f : ℕ → ℕ) : ℕ → ℕ :=
  (exists_index (strictMono_cut f) rfl).choose

private theorem index_spec (f : ℕ → ℕ) (n : ℕ) :
    cut f (index f n) ≤ n ∧ n < cut f (index f n + 1) :=
  (exists_index (strictMono_cut f) rfl).choose_spec n

private theorem index_cut (f : ℕ → ℕ) (j : ℕ) : index f (cut f j) = j := by
  have h1 := (strictMono_cut f).lt_iff_lt.mp (index_spec f (cut f j)).2
  have h2 := (strictMono_cut f).le_iff_le.mp (index_spec f (cut f j)).1
  lia

private theorem index_mono (f : ℕ → ℕ) : Monotone (index f) := fun m n h ↦ by
  have := (strictMono_cut f).lt_iff_lt.mp
    ((index_spec f m).1.trans_lt (h.trans_lt (index_spec f n).2))
  lia

/-- The union of the intervals whose number is `c` modulo `4`. -/
private def colour (f : ℕ → ℕ) (c : ℕ) : Set ℕ := {n | index f n % 4 = c}

private theorem infinite_colour (f : ℕ → ℕ) {c : ℕ} (hc : c < 4) : (colour f c).Infinite := by
  refine infinite_of_injective_forall_mem (f := fun j ↦ cut f (4 * j + c))
    (fun i j h ↦ ?_) fun j ↦ ?_
  · have := (strictMono_cut f).injective h
    lia
  · change index f (cut f _) % 4 = c
    rw [index_cut]
    lia

section Reaping

variable {R : Set (Set ℕ)} (hinf : ∀ b ∈ R, b.Infinite) (hne : R.Nonempty)
  (hR : ∀ b ∈ R, ∀ x, ∃ c ∈ R, c ⊆ b ∧ (c ⊆ x ∨ Disjoint c x))
  (hlt : #R < groupwiseDensityNumber)

include hinf hne hR

private theorem exists_colour (f : ℕ → ℕ) : ∃ b ∈ R, ∃ c < 4, b ⊆ colour f c := by
  obtain ⟨b, hb⟩ := hne
  exact exists_constant hR hinf (fun n ↦ index f n % 4) 4 b hb fun n _ ↦ Nat.mod_lt _ (by simp)

include hlt

/-- If a reaping family has fewer than `𝔤` members, then `𝔠 ≤ 𝔡`. -/
private theorem continuum_le_dominatingNumber : 𝔠 ≤ dominatingNumber := by
  classical
  by_contra! hd
  obtain ⟨D, hD, hDc⟩ := exists_dominating_cardinal_eq
  let S : Set (Set ℕ) := range fun p : D × Fin 4 ↦ colour p.1.val p.2
  have hS : #S < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id, hDc]
    exact mul_lt_of_lt aleph0_le_continuum hd ((lt_aleph0_of_finite _).trans aleph0_lt_continuum)
  have hSi : ∀ r ∈ S, r.Infinite := by
    rintro _ ⟨p, rfl⟩
    exact infinite_colour _ p.2.isLt
  -- The sets which almost contain no member of `S` form a groupwise dense family.
  have hG : GroupwiseDense {X : Set ℕ | X.Infinite ∧ ∀ r ∈ S, (r \ X).Infinite} := by
    refine ⟨fun _ h ↦ h.1, fun X hX Y hY hYX ↦ ⟨hY, fun r hr hf ↦ hX.2 r hr ?_⟩, fun f hf ↦ ?_⟩
    · refine (hf.union hYX).subset fun n hn ↦ ?_
      by_cases h : n ∈ Y
      · exact .inr ⟨h, hn.2⟩
      · exact .inl ⟨hn.1, h⟩
    · obtain ⟨I, hI, hId⟩ :=
        AlmostDisjointnessPrinciples.exists_ad_family_continuum_subset infinite_univ
      let U (x : ℕ → Bool) : Set ℕ := ⋃ n ∈ I x, Ico (f n) (f (n + 1))
      have hU (x) : (U x).Infinite := by
        refine infinite_of_forall_exists_gt fun n ↦ ?_
        obtain ⟨k, hk, hnk⟩ := (hI x).2.exists_gt n
        exact ⟨f k, mem_iUnion₂.mpr ⟨k, hk, le_rfl, hf k.lt_succ_self⟩, hnk.trans_le hf.le_apply⟩
      have hUd {x y} (hxy : x ≠ y) : (U x ∩ U y).Finite := by
        have hfin : (I x ∩ I y).Finite := hId x y hxy
        refine (hfin.biUnion fun k _ ↦ finite_Iio (f (k + 1))).subset ?_
        rintro n ⟨h1, h2⟩
        obtain ⟨j, hj, hj1, hj2⟩ := mem_iUnion₂.mp h1
        obtain ⟨k, hk, hk1, hk2⟩ := mem_iUnion₂.mp h2
        have h3 := hf.lt_iff_lt.mp (hj1.trans_lt hk2)
        have h4 := hf.lt_iff_lt.mp (hk1.trans_lt hj2)
        obtain rfl : j = k := by lia
        exact mem_iUnion₂.mpr ⟨j, ⟨hj, hk⟩, hj2⟩
      by_contra! hn
      have hbad (x : ℕ → Bool) : ∃ r : S, (r.val \ U x).Finite := by
        by_contra! h
        exact hn (I x) (hI x).2 ⟨hU x, fun r hr ↦ h ⟨r, hr⟩⟩
      choose r hr using hbad
      have hrinj : Function.Injective r := fun x y hxy ↦ by
        by_contra hne
        refine hSi _ (r x).property ((((hr x).union (hr y)).union (hUd hne)).subset fun n hn ↦ ?_)
        by_cases h1 : n ∈ U x
        · by_cases h2 : n ∈ U y
          · exact .inr ⟨h1, h2⟩
          · exact .inl (.inr ⟨hxy ▸ hn, h2⟩)
        · exact .inl (.inl ⟨hn, h1⟩)
      exact ((mk_le_of_injective hrinj).trans_lt hS).ne (by simp)
  obtain ⟨W, hW, hWR⟩ := exists_good hG hlt hinf hne
  choose g hgW hg using fun n ↦ hW.exists_gt n
  obtain ⟨f, hf, hgf⟩ := hD g
  obtain ⟨l, hl⟩ := eventually_atTop.mp hgf
  -- Almost all intervals of `f` meet `W`.
  have hmeet {j : ℕ} (hj : l ≤ j) : ∃ w ∈ W, cut f j < w ∧ w ≤ cut f (j + 1) := by
    refine ⟨_, hgW (cut f j), hg _, ?_⟩
    rw [cut_succ]
    exact (hl _ (hj.trans (strictMono_cut f).le_apply)).trans (le_hull f le_rfl)
  obtain ⟨b, hb, c, hc, hbc⟩ := exists_colour hinf hne hR f
  obtain ⟨A, hA, hbA⟩ := hWR b hb
  refine hA.2 (colour f ((c + 2) % 4)) ⟨(⟨f, hf⟩, ⟨_, Nat.mod_lt _ (by simp)⟩), rfl⟩ ?_
  refine (hbA.union (finite_Iio (cut f (l + 2)))).subset fun n ⟨hn, hnA⟩ ↦ ?_
  by_contra h
  rw [mem_union, not_or, mem_Iio, not_lt] at h
  refine h.1 ⟨fun m hm hs ↦ ?_, hnA⟩
  have h1 : index f n % 4 = (c + 2) % 4 := hn
  have h2 : index f m % 4 = c := hbc hm
  have h3 : l + 2 ≤ index f n := by simpa only [index_cut] using index_mono f h.2
  have hin := index_spec f n
  have him := index_spec f m
  rcases Nat.lt_or_ge (index f n + 1) (index f m) with h4 | h4
  · obtain ⟨w, hw, hw1, hw2⟩ := hmeet (j := index f n + 1) (by lia)
    have h5 := (strictMono_cut f).monotone (show index f n + 1 + 1 ≤ index f m by lia)
    have := (hs w hw).mp (by lia)
    lia
  · obtain ⟨w, hw, hw1, hw2⟩ := hmeet (j := index f n - 1) (by lia)
    rw [show index f n - 1 + 1 = index f n by lia] at hw2
    have h5 := (strictMono_cut f).monotone (show index f m + 1 ≤ index f n - 1 by lia)
    have := (hs w hw).mpr (by lia)
    lia

/-- If a reaping family has fewer than `𝔤` members, then `𝔡 ≤ 𝔤`. -/
private theorem dominatingNumber_le_groupwiseDensityNumber :
    dominatingNumber ≤ groupwiseDensityNumber := by
  classical
  by_contra! hd
  obtain ⟨C, hC, he, hCc⟩ := exists_groupwiseDensityNumber
  choose W hW hWR using fun G : C ↦ exists_good (hC _ G.property) hlt hinf hne
  -- A bound for an interval of `W G` beyond `n` which contains an element of `b`.
  have hex (p : C × R) (n : ℕ) : ∃ l, ∃ v ∈ W p.1, ∃ m ∈ p.2.val, ∃ w ∈ W p.1,
      n ≤ v ∧ v ≤ m ∧ m < w ∧ w ≤ l := by
    obtain ⟨v, hv, h1⟩ := (hW p.1).exists_gt n
    obtain ⟨m, hm, h2⟩ := (hinf _ p.2.property).exists_gt v
    obtain ⟨w, hw, h3⟩ := (hW p.1).exists_gt m
    exact ⟨w, v, hv, m, hm, w, hw, h1.le, h2.le, h3, le_rfl⟩
  choose g hg using hex
  have hng : ¬IsDominating (range g) := fun h ↦ by
    have hle : dominatingNumber ≤ #(range g) := csInf_le' ⟨_, h, rfl⟩
    refine hd.not_ge (hle.trans (mk_range_le.trans ?_))
    rw [mk_prod, lift_id, lift_id, hCc]
    exact (mul_le_mul' le_rfl hlt.le).trans 
      (mul_eq_self aleph0_lt_groupwiseDensityNumber.le).le
  simp only [IsDominating, not_forall, not_exists, not_and] at hng
  obtain ⟨f, hf⟩ := hng
  obtain ⟨b, hb, c, hc, hbc⟩ := exists_colour hinf hne hR f
  suffices h : colour f ((c + 2) % 4) ∈ ⋂₀ C by exact notMem_empty _ (he ▸ h)
  intro G hG
  -- The points whose interval of `W G` lies in two adjacent intervals of `f`.
  obtain ⟨d, hd, hdb, hx⟩ := hR b hb {m | ∃ v ∈ W ⟨G, hG⟩, ∃ w ∈ W ⟨G, hG⟩,
    v ≤ m ∧ m < w ∧ index f w ≤ index f v + 1}
  replace hx := hx.resolve_right fun hx ↦ by
    have h := hf _ ⟨(⟨G, hG⟩, ⟨d, hd⟩), rfl⟩
    rw [EventuallyLE, not_eventually] at h
    obtain ⟨n, hn⟩ := h.exists
    obtain ⟨v, hv, m, hm, w, hw, h1, h2, h3, h4⟩ := hg (⟨G, hG⟩, ⟨d, hd⟩) n
    refine disjoint_left.mp hx hm ⟨v, hv, w, hw, h2, h3, ?_⟩
    have h5 : w < cut f (index f n + 1 + 1) := by
      rw [cut_succ]
      exact (h4.trans_lt (not_le.mp hn)).trans_le (le_hull f (index_spec f n).2.le)
    have h6 := (strictMono_cut f).lt_iff_lt.mp ((index_spec f w).1.trans_lt h5)
    have h7 := index_mono f h1
    lia
  obtain ⟨A, hA, hdA⟩ := hWR ⟨G, hG⟩ d hd
  refine (hC G hG).2.1 A hA _ (infinite_colour f (Nat.mod_lt _ (by simp))) (hdA.subset ?_)
  refine sdiff_subset_sdiff_left fun n hn m hm hs ↦ ?_
  obtain ⟨v, hv, w, hw, h1, h2, h3⟩ := hx hm
  have h4 : v ≤ n := (hs v hv).mp h1
  have h5 : n < w := not_le.mp fun h ↦ h2.not_ge ((hs w hw).mpr h)
  have h6 := index_mono f h1
  have h7 := index_mono f h2.le
  have h8 := index_mono f h4
  have h9 := index_mono f h5.le
  have h10 : index f n % 4 = (c + 2) % 4 := hn
  have h11 : index f m % 4 = c := hbc (hdb hm)
  lia

end Reaping

/-! ### The theorems -/

/-- If some family `B` of fewer than `𝔤` infinite sets contains, for each set `x`, a set which is
contained in `x` or disjoint from `x`, then `𝔤 = 𝔠`. -/
theorem groupwiseDensityNumber_eq_continuum_of_reaping {B : Set (Set ℕ)}
    (hB : #B < groupwiseDensityNumber) (hinf : ∀ b ∈ B, b.Infinite)
    (h : ∀ x, ∃ b ∈ B, b ⊆ x ∨ Disjoint b x) : groupwiseDensityNumber = 𝔠 := by
  obtain ⟨R, hRc, hRi, hne, hR⟩ := exists_hereditary_reaping (le_max_left ℵ₀ #B)
    (le_max_right _ _) hinf h
  have hlt : #R < groupwiseDensityNumber := hRc.trans_lt
    (max_lt aleph0_lt_groupwiseDensityNumber hB)
  exact le_antisymm (groupwiseDensityNumber_le_dominatingNumber.trans dominatingNumber_le_continuum)
    ((continuum_le_dominatingNumber hRi hne hR hlt).trans
      (dominatingNumber_le_groupwiseDensityNumber hRi hne hR hlt))

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

open CardinalCharacteristics SelectionPrinciples

/-- If `𝔯 = ℵ₁ < 𝔤`, then `𝔠 = ℵ₂`. -/
theorem continuum_eq_aleph_two_of_millerReaping_of_millerGrouping (hr : MillerReaping)
    (hg : MillerGrouping) : 𝔠 = (ℵ_ 2 : Cardinal.{0}) := by
  have hg' := millerGrouping_iff_lt_groupwiseDensityNumber.mp hg
  have hb : boundingNumber = ℵ₁ := le_antisymm
    (boundingNumber_le_reapingNumber.trans (millerReaping_iff.mp hr).le) aleph_one_le_boundingNumber
  have hs : Order.succ (ℵ₁ : Cardinal.{0}) = ℵ_ 2 := by
    rw [show (2 : Ordinal) = 1 + 1 from one_add_one_eq_two.symm, ← succ_aleph]
  obtain ⟨B, hB, hinf, h⟩ := hr
  rw [← groupwiseDensityNumber_eq_continuum_of_reaping (hB.trans_lt hg') hinf h, ← hs]
  exact le_antisymm (hb ▸ groupwiseDensityNumber_le_succ_boundingNumber) (Order.succ_le_of_lt hg')

end TopologyByExample
