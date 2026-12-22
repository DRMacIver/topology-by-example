/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.TowerUltrafilterPoints
import TopologyByExample.Theorems.PseudoIntersection

/-!
# A space with `α₂` but not `α₁` when the tower and bounding numbers agree

If `𝔱 = 𝔟`, and in particular if `𝔟 = ℵ₁`, then some countable space has the property `α₂` but not
`α₁`. That an unbounded tower gives such a space is stated by Miller and Tsaban, who attribute it
to Nyikos; the proof here is direct.

Take an unbounded family of `𝔟` monotone functions, and a strictly almost decreasing sequence of
infinite sets `T a` of the same length, where `T a` is so sparse that the next member of `T a`
after any given one exceeds the value there of the function with index `a`. The functions taking
each `n` to the least member of `T a` from `n` on are then unbounded. The space consists of the
isolated points of `ℕ × ℕ` and one further point, whose convergent sets are the sets which are
almost disjoint from the graph of each of these functions.

## References

* A. W. Miller and B. Tsaban, *Point-cofinite covers in the Laver model*, Proc. Amer. Math. Soc.
  138 (2010), 3313–3321.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

namespace Alpha

/-! ### One point with prescribed convergent sets -/

/-- The points of a set `W` with a further point. -/
private inductive IdealPoint {W ι : Type} (J : ι → Set W) : Type
  /-- The point which is not isolated. -/
  | infinity : IdealPoint J
  /-- The point given by a member of `W`. -/
  | pt (w : W) : IdealPoint J

namespace IdealPoint

variable {W ι : Type} {J : ι → Set W}

private theorem pt_injective : Function.Injective (pt : W → IdealPoint J) :=
  fun _ _ h ↦ by cases h; rfl

private instance [Countable W] : Countable (IdealPoint J) :=
  Function.Surjective.countable (f := fun x : Option W ↦ x.elim infinity pt) fun x ↦ by
    cases x with
    | infinity => exact ⟨none, rfl⟩
    | pt w => exact ⟨some w, rfl⟩

/-- All points of `W` are isolated, and a set containing the further point is open if it almost
contains every set almost disjoint from all `J a`. -/
private instance : TopologicalSpace (IdealPoint J) where
  IsOpen U := infinity ∈ U →
    ∀ A : Set W, (∀ a, (A ∩ J a).Finite) → {w ∈ A | pt w ∉ U}.Finite
  isOpen_univ _ A _ := finite_empty.subset fun w hw ↦ hw.2 (mem_univ _)
  isOpen_inter U V hU hV h A hA := by
    refine ((hU h.1 A hA).union (hV h.2 A hA)).subset fun w hw ↦ ?_
    by_cases hwU : pt w ∈ U
    · exact Or.inr ⟨hw.1, fun hwV ↦ hw.2 ⟨hwU, hwV⟩⟩
    · exact Or.inl ⟨hw.1, hwU⟩
  isOpen_sUnion S hS h A hA := by
    obtain ⟨U, hUS, hU⟩ := h
    exact (hS U hUS hU A hA).subset fun w hw ↦ ⟨hw.1, fun hwU ↦ hw.2 ⟨U, hUS, hwU⟩⟩

private theorem isOpen_iff {U : Set (IdealPoint J)} : IsOpen U ↔ (infinity ∈ U →
    ∀ A : Set W, (∀ a, (A ∩ J a).Finite) → {w ∈ A | pt w ∉ U}.Finite) :=
  Iff.rfl

/-- A set converges to the further point if and only if its trace on `W` is almost disjoint from
every `J a`. -/
private theorem converges_infinity_iff {S : Set (IdealPoint J)} :
    Converges infinity S ↔
      ∀ a, ({w : W | pt w ∈ S} ∩ J a).Finite := by
  constructor
  · intro h a
    let U : Set (IdealPoint J) := {x | ∀ w ∈ J a, x ≠ pt w}
    have hU : IsOpen U := isOpen_iff.mpr fun _ A hA ↦ (hA a).subset fun w hw ↦ by
      refine ⟨hw.1, by_contra fun hwJ ↦ hw.2 fun v hv he ↦ hwJ ?_⟩
      exact pt_injective he ▸ hv
    have hn : infinity ∈ U := fun _ _ ↦ nofun
    exact Finite.of_finite_image ((h U (hU.mem_nhds hn)).subset (by
      rintro _ ⟨w, hw, rfl⟩
      exact ⟨hw.1, fun hwU ↦ hwU w hw.2 rfl⟩)) pt_injective.injOn
  · intro h U hU
    obtain ⟨V, hVU, hV, hn⟩ := mem_nhds_iff.mp hU
    refine (((isOpen_iff.mp hV hn _ h).image pt).insert infinity).subset ?_
    rintro (_ | w) hw
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨w, ⟨hw.1, fun hwV ↦ hw.2 (hVU hwV)⟩, rfl⟩

/-- No infinite set converges to a point of `W`. -/
private theorem not_converges_pt {S : Set (IdealPoint J)} (hS : S.Infinite) (w : W) :
    ¬Converges (pt w) S := by
  intro h
  have ho : IsOpen ({pt w} : Set (IdealPoint J)) :=
    isOpen_iff.mpr fun hn ↦ (nomatch mem_singleton_iff.mp hn)
  exact hS ((h _ (ho.mem_nhds (mem_singleton _))).of_sdiff (finite_singleton _))

end IdealPoint

/-! ### A sparse tower -/

/-- Every infinite set has an infinite subset in which the member after `x` is at least `f x`. -/
private theorem exists_sparse {Y : Set ℕ} (hY : Y.Infinite) (f : ℕ → ℕ) :
    ∃ S ⊆ Y, S.Infinite ∧ ∀ x ∈ S, ∀ y ∈ S, x < y → f x ≤ y := by
  choose g hgY hg using fun n ↦ hY.exists_gt n
  let s : ℕ → ℕ := fun k ↦ Nat.rec (g 0) (fun _ x ↦ g (max x (f x))) k
  have hs (k : ℕ) : s (k + 1) = g (max (s k) (f (s k))) := rfl
  have hlt (k : ℕ) : s k < s (k + 1) ∧ f (s k) < s (k + 1) := by
    rw [hs]
    exact ⟨(le_max_left _ _).trans_lt (hg _), (le_max_right _ _).trans_lt (hg _)⟩
  have hmono : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ (hlt k).1
  refine ⟨range s, ?_, infinite_range_of_injective hmono.injective, ?_⟩
  · rintro _ ⟨k, rfl⟩
    cases k
    · exact hgY _
    · exact hgY _
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact (hlt i).2.le.trans (hmono.monotone (hmono.lt_iff_lt.mp h))

/-- A strictly almost decreasing sequence of length `𝔱` whose terms are sparse for prescribed
functions. -/
private theorem exists_sparse_tower (f : towerLength.ToType → ℕ → ℕ) :
    ∃ T : towerLength.ToType → Set ℕ, (∀ a, (T a).Infinite) ∧ (∀ b a, b < a → T a ⊆* T b) ∧
      ∀ a, ∀ x ∈ T a, ∀ y ∈ T a, x < y → f a x ≤ y := by
  classical
  let Good (a : towerLength.ToType) (R : Iio a → Set ℕ) (Y : Set ℕ) : Prop :=
    Y.Infinite ∧ (∀ b, Y ⊆* R b ∧ (R b \ Y).Infinite) ∧ ∀ x ∈ Y, ∀ y ∈ Y, x < y → f a x ≤ y
  let pick (a : towerLength.ToType) (R : Iio a → Set ℕ) : Set ℕ :=
    if h : ∃ Y, Good a R Y then h.choose else ∅
  let T : towerLength.ToType → Set ℕ := wellFounded_lt.fix fun a rec ↦
    pick a fun b ↦ rec b b.property
  have hT (a : towerLength.ToType) : T a = pick a fun b ↦ T b := by
    dsimp only [T]
    rw [WellFounded.fix_eq]
  have hmain (a : towerLength.ToType) : Good a (fun b ↦ T b) (T a) := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have hex : ∃ Y, Good a (fun b ↦ T b) Y := by
        obtain ⟨P, hP, hPT⟩ := exists_pseudoIntersection_Iio a (T := fun b ↦ T b)
          (fun b ↦ (ih b b.property).1)
          (fun b c hbc ↦ hbc.eq_or_lt.elim (fun h ↦ h ▸ AlmostSubset.rfl)
            fun h ↦ ((ih c c.property).2.1 ⟨b, h⟩).1)
          fun b c hbc ↦ ((ih c c.property).2.1 ⟨b, hbc⟩).2
        obtain ⟨H, hHP, hH, hPH⟩ := exists_infinite_subset_infinite_sdiff hP
        obtain ⟨S, hSH, hS, hsp⟩ := exists_sparse hH (f a)
        refine ⟨S, hS, fun b ↦ ⟨AlmostSubset.subset_trans (hSH.trans hHP) (hPT b), ?_⟩, hsp⟩
        refine ((hPT b).infinite_sdiff hPH).mono (sdiff_subset_sdiff_right hSH)
      rw [hT]
      simp only [pick, hex, ↓reduceDIte]
      exact hex.choose_spec
  exact ⟨T, fun a ↦ (hmain a).1, fun b a h ↦ ((hmain a).2.1 ⟨b, h⟩).1, fun a ↦ (hmain a).2.2⟩

/-! ### The space -/

open IdealPoint in
/-- If `𝔱 = 𝔟` then some countable space has the property `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_towerNumber_eq (h : towerNumber = boundingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  classical
  let L := towerLength.ToType
  -- An unbounded family of monotone functions indexed by the levels.
  obtain ⟨F, hF, hFc⟩ := exists_unbounded_cardinal_eq
  obtain ⟨i⟩ : Nonempty (L ≃ F) := Cardinal.eq.mp (by
    rw [mk_toType_towerLength, h, hFc])
  let hull (f : ℕ → ℕ) (n : ℕ) : ℕ := (Finset.range (n + 1)).sup f
  have le_hull (f : ℕ → ℕ) {m n : ℕ} (hmn : m ≤ n) : f m ≤ hull f n :=
    Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))
  obtain ⟨T, hT, hdec, hsp⟩ := exists_sparse_tower fun a ↦ hull (i a).val
  have hle (b a : L) (hba : b ≤ a) : T a ⊆* T b :=
    hba.eq_or_lt.elim (fun h ↦ h ▸ AlmostSubset.rfl) (hdec b a)
  -- `next a n` is the least member of `T a` from `n` on.
  have hnext (a : L) (n : ℕ) : ∃ m ∈ T a, n ≤ m ∧ ∀ k ∈ T a, n ≤ k → m ≤ k := by
    have hex : ∃ m, m ∈ T a ∧ n ≤ m := by
      obtain ⟨m, hm, hnm⟩ := (hT a).exists_gt n
      exact ⟨m, hm, hnm.le⟩
    exact ⟨Nat.find hex, (Nat.find_spec hex).1, (Nat.find_spec hex).2,
      fun k hk hnk ↦ Nat.find_min' hex ⟨hk, hnk⟩⟩
  choose next hnextT hnextle hnextmin using hnext
  have hunb (g : ℕ → ℕ) : ¬∀ a, next a ≤ᶠ[atTop] g := by
    intro hg
    refine hF ⟨fun n ↦ hull g (hull g n + 1), fun f hf ↦ ?_⟩
    obtain ⟨a, ha⟩ := i.surjective ⟨f, hf⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hg a)
    refine eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
    have h1 : next a n ≤ hull g n := (hN n hn).trans (le_hull g le_rfl)
    have h2 : next a (next a n + 1) ≤ hull g (hull g n + 1) :=
      (hN _ (hn.trans ((hnextle a n).trans (Nat.le_succ _)))).trans
        (le_hull g (Nat.succ_le_succ h1))
    have h3 := hsp a _ (hnextT a n) _ (hnextT a (next a n + 1)) (hnextle a _)
    rw [ha] at h3
    exact (le_hull f (hnextle a n)).trans (h3.trans h2)
  -- Hence the tower has no pseudo-intersection.
  have hpseudo {Y : Set ℕ} (hY : Y.Infinite) : ∃ a, (Y \ T a).Infinite := by
    by_contra! hn
    choose g hgY hg using fun n ↦ hY.exists_gt n
    refine hunb g fun a ↦ ?_
    obtain ⟨m, hm⟩ := (hn a).bddAbove
    refine eventually_atTop.mpr ⟨m, fun n hmn ↦ hnextmin a n _ (by_contra fun hT ↦ ?_) (hg n).le⟩
    exact (hm ⟨hgY n, hT⟩).not_gt (hmn.trans_lt (hg n))
  -- `(n, k)` represents the pair of `n` and `n + k`.
  let φ (w : ℕ × ℕ) : ℕ := w.1 + w.2
  have hφ {S : Set ℕ} (hS : S.Finite) : (φ ⁻¹' S).Finite := by
    obtain ⟨m, hm⟩ := hS.bddAbove
    refine ((finite_Iic m).prod (finite_Iic m)).subset fun w hw ↦ ?_
    have := hm hw
    exact ⟨(Nat.le_add_right _ _).trans this, (Nat.le_add_left _ _).trans this⟩
  let J (a : L) : Set (ℕ × ℕ) := {w | φ w = next a w.1}
  let X := IdealPoint J
  refine ⟨X, inferInstance, inferInstance, ⟨?_⟩, fun h1 ↦ ?_⟩
  · rintro (_ | w) s hs -
    · let A (n : ℕ) : Set (ℕ × ℕ) := {w | (pt w : X) ∈ s n}
      have hAJ (n : ℕ) (a : L) : (A n ∩ J a).Finite :=
        converges_infinity_iff.mp (hs n).2.2 a
      have hAinf (n : ℕ) : (A n).Infinite := fun hf ↦ (hs n).2.1 <|
        ((hf.image pt).insert infinity).subset (by
          rintro (_ | w) hw
          · exact mem_insert _ _
          · exact mem_insert_of_mem _ ⟨w, hw, rfl⟩)
      have hφA (n : ℕ) : (φ '' A n).Infinite := fun hf ↦
        hAinf n ((hφ hf).subset (subset_preimage_image _ _))
      choose c hc using fun n ↦ hpseudo (hφA n)
      obtain ⟨d, hd⟩ := exists_forall_lt_of_countable_towerLength (countable_range c)
      -- Keep the points of `A n` lying over the complement of `T d`.
      let B (n : ℕ) : Set (ℕ × ℕ) := {w ∈ A n | φ w ∉ T d}
      have hBinf (n : ℕ) : (B n).Infinite := by
        intro hf
        have hinf := (hc n).sdiff (hdec (c n) d (hd _ ⟨n, rfl⟩))
        refine hinf ((hf.image φ).subset ?_)
        rintro _ ⟨⟨⟨w, hw, rfl⟩, hw'⟩, hw''⟩
        exact ⟨w, ⟨hw, fun hT ↦ hw'' ⟨hT, hw'⟩⟩, rfl⟩
      let code : ℕ × ℕ → ℕ := fun w ↦ Nat.pair w.1 w.2
      have hcode {S : Set ℕ} (hS : S.Finite) : (code ⁻¹' S).Finite :=
        hS.preimage Nat.pairEquiv.injective.injOn
      have hbd (b : L) (n : ℕ) : ∃ m, ∀ w ∈ B n ∩ J b, code w ≤ m := by
        obtain ⟨m, hm⟩ := (((hAJ n b).subset (inter_subset_inter_left _ (sep_subset _ _))).image
          code).bddAbove
        exact ⟨m, fun w hw ↦ hm ⟨w, hw, rfl⟩⟩
      choose q hq using hbd
      obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := q '' Iio d)
        (mk_image_le.trans_lt (h ▸ TowerUltrafilter.card_Iio_lt d))
      let C : Set (ℕ × ℕ) := ⋃ n, {w ∈ B n | g n < code w}
      have hCB (n : ℕ) : (A n ∩ C).Infinite := by
        refine ((hBinf n).sdiff (hcode (finite_Iic (g n)))).mono fun w hw ↦ ?_
        exact ⟨hw.1.1, mem_iUnion.mpr ⟨n, hw.1, not_le.mp hw.2⟩⟩
      have hCJ (a : L) : (C ∩ J a).Finite := by
        rcases lt_or_ge a d with had | hda
        · obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (q a) ⟨a, had, rfl⟩)
          refine ((finite_Iio N).biUnion fun n _ ↦ hAJ n a).subset fun w hw ↦ ?_
          obtain ⟨n, hn, hgn⟩ := mem_iUnion.mp hw.1
          refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hNn ↦ ?_), hn.1, hw.2⟩
          exact ((hq a n w ⟨hn, hw.2⟩).trans (hN n hNn)).not_gt hgn
        · refine (hφ (hle d a hda)).subset fun w hw ↦ ?_
          obtain ⟨n, hn, -⟩ := mem_iUnion.mp hw.1
          exact ⟨(show φ w = next a w.1 from hw.2) ▸ hnextT a w.1, hn.2⟩
      have hsome : Function.Injective (pt : ℕ × ℕ → X) := pt_injective
      have hpre : {w | (pt w : X) ∈ pt '' C} = C :=
        preimage_image_eq C hsome
      refine ⟨pt '' C, ?_, (to_countable C).image _,
        ((hCB 0).mono inter_subset_right).image hsome.injOn,
        converges_infinity_iff.mpr fun a ↦ ?_, fun n ↦ ?_⟩
      · rintro _ ⟨w, hw, rfl⟩
        obtain ⟨n, hn, -⟩ := mem_iUnion.mp hw
        exact mem_iUnion.mpr ⟨n, hn.1⟩
      · rw [hpre]
        exact hCJ a
      · refine ((hCB n).image hsome.injOn).mono ?_
        rintro _ ⟨w, hw, rfl⟩
        exact ⟨hw.1, w, hw.2, rfl⟩
    · exact (not_converges_pt (hs 0).2.1 w (hs 0).2.2).elim
  · -- The columns converge, but a set almost containing them all meets some graph infinitely often.
    let s (n : ℕ) : Set X := range fun k ↦ pt (n, k)
    have hinj (n : ℕ) : Function.Injective fun k ↦ (pt (n, k) : X) :=
      pt_injective.comp (Prod.mk_right_injective n)
    have hsJ (n : ℕ) (a : L) : ({w | (pt w : X) ∈ s n} ∩ J a).Finite := by
      refine (finite_singleton (n, next a n - n)).subset ?_
      rintro ⟨n', k⟩ ⟨⟨k', hk'⟩, hw⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (pt_injective hk')
      change n + k' = next a n at hw
      rw [mem_singleton_iff, ← hw, Nat.add_sub_cancel_left]
    obtain ⟨A, -, -, -, hA, hcap⟩ := h1.out infinity s
      (fun n ↦ ⟨countable_range _, infinite_range_of_injective (hinj n),
        converges_infinity_iff.mpr (hsJ n)⟩) (fun h ↦ nomatch h)
    have hbd (n : ℕ) : ∃ m, ∀ k, (pt (n, k) : X) ∉ A → k ≤ m := by
      obtain ⟨m, hm⟩ := ((hcap n).preimage (hinj n).injOn).bddAbove
      exact ⟨m, fun k hk ↦ hm ⟨⟨k, rfl⟩, hk⟩⟩
    choose g hg using hbd
    refine hunb (fun n ↦ n + g n) fun a ↦ ?_
    have hfin := (converges_infinity_iff.mp hA a).image Prod.fst
    obtain ⟨m, hm⟩ := hfin.bddAbove
    refine eventually_atTop.mpr ⟨m + 1, fun n hn ↦ ?_⟩
    by_contra hlt
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (hnextle a n)
    have hkA : (pt (n, k) : X) ∈ A := by
      by_contra hkA
      have := hg n k hkA
      lia
    have := hm ⟨(n, k), ⟨hkA, hk.symm⟩, rfl⟩
    dsimp only at this
    lia

/-- If `𝔟 = ℵ₁` then some countable space has the property `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_boundingNumber_eq (h : boundingNumber = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X :=
  exists_two_not_one_of_towerNumber_eq <|
    towerNumber_le_boundingNumber.antisymm (h.trans_le aleph_one_le_towerNumber)

end Alpha

end TopologyByExample
