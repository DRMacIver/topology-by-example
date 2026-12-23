/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Guessing
public import TopologyByExample.Forcing.FanGuessing.Internal
import all TopologyByExample.Forcing.SplittingCompacta.Bridge
import TopologyByExample.Forcing.Layer011
import TopologyByExample.Forcing.Layer013
import TopologyByExample.Forcing.Layer014

/-!
# Fan guessing in the universe

If the internal form of the fan guessing principle holds in the universe of all sets, then the
principle holds. Countable ordinals, natural numbers and finite sets are coded by sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel Set Filter Runs
open _root_.TopologyByExample.Forcing.SplittingCompacta
open _root_.TopologyByExample.Capturing
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

/-! ### Codes -/

local notation "ov" => SplittingCompacta.val

private def fs (s : Finset ℕ) : ZFSet.{0} := enc zfNat (s : Set ℕ)

private theorem mem_fs {s : Finset ℕ} {n : ℕ} : zfNat n ∈ fs s ↔ n ∈ s :=
  (code_mem_enc zfNat_injective).trans Finset.mem_coe

private theorem fs_injective : Function.Injective fs := fun _ _ h ↦
  Finset.coe_injective (enc_injective zfNat_injective h)

private theorem fs_subset {s : Finset ℕ} {n : ℕ} : fs s ⊆ zfNat n ↔ s ⊆ Finset.range n := by
  refine ⟨fun h i hi ↦ Finset.mem_range.mpr (zfNat_mem_iff.mp (h (mem_fs.mpr hi))),
    fun h z hz ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := mem_enc.mp hz
  exact zfNat_mem_iff.mpr (Finset.mem_range.mp (h hi))

private theorem exists_fs {z : ZFSet.{0}} {n : ℕ} (hz : z ⊆ zfNat n) : ∃ s, fs s = z := by
  classical
  refine ⟨(Finset.range n).filter fun i ↦ zfNat i ∈ z, ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_,
    fun hx ↦ ?_⟩⟩
  · obtain ⟨i, hi, rfl⟩ := mem_enc.mp hx
    exact (Finset.mem_filter.mp hi).2
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hz hx))
    exact mem_fs.mpr (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (zfNat_mem_iff.mp (hz hx)), hx⟩)

private def np (p : ℕ × ℕ) : ZFSet.{0} := ZFSet.pair (zfNat p.1) (zfNat p.2)

private theorem np_injective : Function.Injective np := fun _ _ h ↦
  Prod.ext (zfNat_injective (ZFSet.pair_inj.mp h).1) (zfNat_injective (ZFSet.pair_inj.mp h).2)

private theorem val_mem (a : OmegaOne) : ov a ∈ aleph1In U := (mem_aleph1 _).mpr ⟨a, rfl⟩

variable {T T' : OmegaOne → Guess} {a δ : OmegaOne}

private def encS (δ : OmegaOne) (T : OmegaOne → Guess) : ZFSet.{0} :=
  ZFSet.range fun c : Iio δ × ℕ ↦
    ZFSet.pair (ov c.1) (ZFSet.pair (zfNat c.2) (np ((T c.1).1 c.2)))

private def encV (δ : OmegaOne) (T : OmegaOne → Guess) : ZFSet.{0} :=
  ZFSet.range fun c : {c : OmegaOne × ℕ × Finset ℕ // c.1 < δ ∧ c.2.2 ∈ (T c.1).2 c.2.1} ↦
    ZFSet.pair (ov c.val.1) (ZFSet.pair (zfNat c.val.2.1) (fs c.val.2.2))

private theorem tr_encS {k : ℕ} {p : ℕ × ℕ} :
    Tr (encS δ T) (ov a) (zfNat k) (np p) ↔ a < δ ∧ (T a).1 k = p := by
  refine ZFSet.mem_range.trans ⟨?_, fun ⟨ha, h⟩ ↦ ⟨(⟨a, ha⟩, k), by rw [h]⟩⟩
  rintro ⟨⟨⟨b, hb⟩, j⟩, h⟩
  obtain ⟨h₁, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h
  obtain rfl := val_injective h₁
  obtain rfl := zfNat_injective h₂
  exact ⟨hb, np_injective h₃⟩

private theorem tr_encV {n : ℕ} {s : Finset ℕ} :
    Tr (encV δ T) (ov a) (zfNat n) (fs s) ↔ a < δ ∧ s ∈ (T a).2 n := by
  refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(a, n, s), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨b, j, t⟩, hb, ht⟩, h⟩
  obtain ⟨h₁, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp h
  obtain rfl := val_injective h₁
  obtain rfl := zfNat_injective h₂
  obtain rfl := fs_injective h₃
  exact ⟨hb, ht⟩

private theorem eq_of_enc (h₁ : encS δ T = encS δ T') (h₂ : encV δ T = encV δ T') (ha : a < δ) :
    T a = T' a := by
  refine Prod.ext (funext fun k ↦ ?_) (funext fun n ↦ Finset.ext fun s ↦ ?_)
  · exact (tr_encS.mp (h₁ ▸ tr_encS.mpr ⟨ha, rfl⟩ :
      Tr (encS δ T') (ov a) (zfNat k) (np ((T a).1 k)))).2.symm
  · exact ⟨fun h ↦ (tr_encV.mp (h₂ ▸ tr_encV.mpr ⟨ha, h⟩ :
      Tr (encV δ T') (ov a) (zfNat n) (fs s))).2, fun h ↦ (tr_encV.mp (h₂ ▸
        tr_encV.mpr ⟨ha, h⟩ : Tr (encV δ T) (ov a) (zfNat n) (fs s))).2⟩

private def encB (B : ℕ → ℕ × ℕ → Set (ℕ × Finset ℕ)) : ZFSet.{0} :=
  ZFSet.range fun c : {c : ℕ × (ℕ × ℕ) × ℕ × Finset ℕ // c.2.2 ∈ B c.1 c.2.1} ↦
    ZFSet.pair (zfNat c.val.1) (ZFSet.pair (np c.val.2.1)
      (ZFSet.pair (zfNat c.val.2.2.1) (fs c.val.2.2.2)))

private theorem tr_encB {B : ℕ → ℕ × ℕ → Set (ℕ × Finset ℕ)} {k i : ℕ} {p : ℕ × ℕ}
    {s : Finset ℕ} :
    Tr (encB B) (zfNat k) (np p) (ZFSet.pair (zfNat i) (fs s)) ↔ (i, s) ∈ B k p := by
  refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(k, p, i, s), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨k', p', i', s'⟩, hB⟩, h⟩
  obtain ⟨h₁, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₂, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h
  obtain rfl := zfNat_injective h₁
  obtain rfl := np_injective h₂
  obtain rfl := zfNat_injective h₃
  obtain rfl := fs_injective h₄
  exact hB

/-- The set which codes a task. -/
private def encQ (Q : Task) : ZFSet.{0} :=
  ZFSet.range fun c : OmegaOne × (OmegaOne → Guess) ↦ ZFSet.pair (ov c.1)
    (ZFSet.pair (ZFSet.pair (encS c.1 c.2) (encV c.1 c.2))
      (ZFSet.pair (graphCode zfNat ov (Q.enum c.1 c.2)) (encB (Q.bad c.1 c.2))))

private theorem encQ_unique (Q : Task) {h c c' : ZFSet.{0}} (hc : Tr (encQ Q) (ov δ) h c)
    (hc' : Tr (encQ Q) (ov δ) h c') : c = c' := by
  obtain ⟨⟨b, T⟩, h₃⟩ := ZFSet.mem_range.mp hc
  obtain ⟨⟨b', T'⟩, h₄⟩ := ZFSet.mem_range.mp hc'
  obtain ⟨hb, h₁⟩ := ZFSet.pair_inj.mp h₃
  obtain ⟨hb', h₂⟩ := ZFSet.pair_inj.mp h₄
  obtain rfl := val_injective hb
  obtain rfl := val_injective hb'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp h₂
  obtain ⟨hS, hV⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₁, h₂⟩ := Q.congr _ T' T fun a ha ↦ eq_of_enc hS hV ha
  simp only [h₁, h₂]

/-! ### Reading the guesses -/

/-- The sets `S` and `V` code the sequence of guesses `T`. -/
private structure Codes (S V : ZFSet.{0}) (T : OmegaOne → Guess) : Prop where
  left : ∀ a k p, Tr S (ov a) (zfNat k) (np p) ↔ (T a).1 k = p
  right : ∀ a n s, Tr V (ov a) (zfNat n) (fs s) ↔ s ∈ (T a).2 n

variable {S V : ZFSet.{0}}

private theorem exists_codes (h : IsGuess U ZFSet.omega (aleph1In U) S V) : ∃ T, Codes S V T := by
  classical
  have h₁ (a : OmegaOne) (k : ℕ) : ∃ p, ∀ q, Tr S (ov a) (zfNat k) (np q) ↔ p = q := by
    obtain ⟨n, hn, r, hr, _, -, rfl, hp, hu⟩ := h.value _ (val_mem a) _ (zfNat_mem_omega k)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
    refine ⟨(n, r), fun q ↦ ⟨fun hq ↦ (np_injective (hu _ (mem_univ _) hq)).symm, fun e ↦ ?_⟩⟩
    exact e ▸ hp
  choose f hf using h₁
  refine ⟨fun a ↦ (f a, fun n ↦ (Finset.range n).powerset.filter fun s ↦
    Tr V (ov a) (zfNat n) (fs s)), hf, fun a n s ↦ ⟨fun hs ↦ ?_, fun hs ↦
      (Finset.mem_filter.mp hs).2⟩⟩
  refine Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr ?_, hs⟩
  obtain ⟨_, -, m, -, z, -, _, -, hz, rfl, he⟩ := h.right _ hs
  obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact fs_subset.mp hz

private theorem starts_iff {q : ZFSet.{0}} : Starts (ov δ) (ZFSet.pair (ov a) q) ↔ a < δ := by
  constructor
  · rintro ⟨b, hb, t, -, q', -, he⟩
    exact val_mem_val.mp ((ZFSet.pair_inj.mp he).1 ▸ hb)
  · intro h
    refine ⟨ov a, val_mem_val.mpr h, {ov a, q}, ?_, q, ?_, rfl⟩
    · simp [ZFSet.pair]
    · simp

private theorem Codes.restricts (hT : Codes S V T)
    (h : IsGuess U ZFSet.omega (aleph1In U) S V) (δ : OmegaOne) :
    Restricts (ov δ) S (encS δ T) ∧ Restricts (ov δ) V (encV δ T) := by
  refine ⟨⟨fun u hu ↦ ?_, fun u hu hδ ↦ ?_⟩, ⟨fun u hu ↦ ?_, fun u hu hδ ↦ ?_⟩⟩
  · obtain ⟨⟨⟨a, ha⟩, k⟩, rfl⟩ := ZFSet.mem_range.mp hu
    exact ⟨(hT.left a k _).mpr rfl, starts_iff.mpr ha⟩
  · obtain ⟨a, ha, k, hk, n, hn, r, hr, _, -, _, -, rfl, rfl, rfl⟩ := h.left u hu
    obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
    have hu' : Tr S (ov a) (zfNat k) (np (n, r)) := hu
    have h' : Tr (encS δ T) (ov a) (zfNat k) (np (n, r)) :=
      tr_encS.mpr ⟨starts_iff.mp hδ, (hT.left a k (n, r)).mp hu'⟩
    exact h'
  · obtain ⟨⟨⟨a, n, s⟩, ha, hs⟩, rfl⟩ := ZFSet.mem_range.mp hu
    exact ⟨(hT.right a n s).mpr hs, starts_iff.mpr ha⟩
  · obtain ⟨a, ha, n, hn, z, -, _, -, hz, rfl, rfl⟩ := h.right u hu
    obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, rfl⟩ := exists_fs hz
    have h' : Tr (encV δ T) (ov a) (zfNat n) (fs s) :=
      tr_encV.mpr ⟨starts_iff.mp hδ, (hT.right a n s).mp hu⟩
    exact h'

/-! ### Correct guesses -/

private theorem reads (e : ℕ → OmegaOne) (δ : OmegaOne) (p : Point) :
    Reads ZFSet.omega (graphCode zfNat ov e) (ov δ) (enc ov {a | p a = true})
      (enc zfNat (reading e δ p)) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, -, rfl⟩ := mem_enc.mp hz
    exact zfNat_mem_omega i
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine (code_mem_enc zfNat_injective).trans ⟨fun ⟨h₁, h₂⟩ ↦ ⟨ov (e i), val_mem_val.mpr h₁,
      (mem_graphCode zfNat_injective val_injective).mpr rfl, (code_mem_enc val_injective).mpr h₂⟩,
        ?_⟩
    rintro ⟨ξ, hξ, he, hp⟩
    obtain ⟨a, ha, rfl⟩ := SplittingCompacta.mem_val.mp hξ
    obtain rfl := (mem_graphCode zfNat_injective val_injective).mp he
    exact ⟨ha, (code_mem_enc val_injective).mp hp⟩

private theorem partAt_iff {y : Set ℕ} {n : ℕ} {z : ZFSet.{0}} :
    PartAt (enc zfNat y) (zfNat n) z ↔ z = fs (part y n) := by
  constructor
  · rintro ⟨hz, h⟩
    obtain ⟨s, rfl⟩ := exists_fs hz
    refine congrArg fs (Finset.ext fun i ↦ ?_)
    rw [mem_part]
    refine ⟨fun hi ↦ ?_, fun ⟨hi, hy⟩ ↦ ?_⟩
    · have hin := Finset.mem_range.mp (fs_subset.mp hz hi)
      exact ⟨hin, (code_mem_enc zfNat_injective).mp
        ((h _ (zfNat_mem_iff.mpr hin)).mp (mem_fs.mpr hi))⟩
    · exact mem_fs.mp ((h _ (zfNat_mem_iff.mpr hi)).mpr ((code_mem_enc zfNat_injective).mpr hy))
  · rintro rfl
    refine ⟨fs_subset.mpr fun i hi ↦ Finset.mem_range.mpr (mem_part.mp hi).1, fun j hj ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
    rw [mem_fs, code_mem_enc zfNat_injective, mem_part]
    exact and_iff_right (zfNat_mem_iff.mp hj)

private theorem admitsAt_iff {B : ℕ → ℕ × ℕ → Set (ℕ × Finset ℕ)} {k : ℕ} {p : ℕ × ℕ}
    {y : Set ℕ} :
    AdmitsAt U ZFSet.omega (encB B) (zfNat k) (np p) (enc zfNat y) ↔ Admits (B k p) y := by
  constructor
  · intro h n hn
    exact h _ (zfNat_mem_omega n) _ (mem_univ _) _ (mem_univ _) (partAt_iff.mpr rfl) rfl
      (tr_encB.mpr hn)
  · intro h i hi z _ c _ hz hc ht
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := partAt_iff.mp hz
    subst hc
    exact h i (tr_encB.mp ht)

private theorem card_of_code {α : Type} {g : α → ZFSet.{0}} (hg : Function.Injective g)
    {κ : ZFSet.{0}} (hκ : ∀ x, x ∈ κ ↔ ∃ a, g a = x) : ZFSet.card κ = Cardinal.mk α := by
  have e : α ≃ {x // x ∈ κ} := Equiv.ofBijective (fun a ↦ ⟨g a, (hκ _).mpr ⟨a, rfl⟩⟩)
    ⟨fun a b h ↦ hg (congrArg Subtype.val h), fun ⟨x, hx⟩ ↦
      let ⟨a, ha⟩ := (hκ x).mp hx
      ⟨a, Subtype.ext ha⟩⟩
  have h₁ := Cardinal.mk_congr_lift.{0, 1} e
  have h₂ : Cardinal.mk {x // x ∈ κ} = Cardinal.lift.{1, 0} (ZFSet.card κ) :=
    ZFSet.cardinalMk_coe_sort
  rw [h₂] at h₁
  exact (Cardinal.lift_injective.{1, 0} (h₁.trans (Cardinal.lift_uzero _))).symm

private theorem Codes.small (hT : Codes S V T) (h : IsGuess U ZFSet.omega (aleph1In U) S V)
    {n k : ℕ} (hs : SmallAt U V (ov δ) (zfNat n) (zfNat k)) : 2 ^ 2 ^ #((T δ).2 n) ≤ k := by
  obtain ⟨W, -, X, -, Y, -, hW, hX, hY, hi⟩ := hs
  have hWc : ZFSet.card W = #((T δ).2 n) := by
    rw [card_of_code (α := (T δ).2 n) (g := fun s ↦ fs s) (fs_injective.comp
      Subtype.val_injective) fun x ↦ ?_, Cardinal.mk_coe_finset]
    rw [hW x (mem_univ _)]
    constructor
    · intro hx
      obtain ⟨_, -, m, -, z, -, _, -, hz, rfl, he⟩ := h.right _ hx
      obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨s, rfl⟩ := exists_fs hz
      exact ⟨⟨s, (hT.right δ n s).mp hx⟩, rfl⟩
    · rintro ⟨⟨s, hs⟩, rfl⟩
      exact (hT.right δ n s).mpr hs
  have hXc : X = ZFSet.powerset W := ZFSet.ext fun u ↦
    (hX u (mem_univ _)).trans ZFSet.mem_powerset.symm
  have hYc : Y = ZFSet.powerset X := ZFSet.ext fun u ↦
    (hY u (mem_univ _)).trans ZFSet.mem_powerset.symm
  have hc := hasInjectionIn_univ_iff.mp hi
  rw [hYc, hXc, ZFSet.card_powerset, ZFSet.card_powerset, hWc, zfNat_eq_toZFSet,
    Ordinal.card_toZFSet, Ordinal.card_nat] at hc
  exact_mod_cast hc

private theorem Codes.isCorrect (hT : Codes S V T)
    (h : IsGuess U ZFSet.omega (aleph1In U) S V) {Q : Task} {f x : Point}
    (hc : IsCorrect U ZFSet.omega (aleph1In U) S V (graphCode zfNat ov (Q.enum δ T))
      (encB (Q.bad δ T)) (ov δ) (enc ov {a | f a = true}) (enc ov {a | x a = true})) :
    Q.IsCorrect T f x δ := by
  refine ⟨fun hk ↦ frequently_atTop.mpr fun m ↦ ?_, fun n ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨k, hk, hmk, p, -, hp, ha⟩ := hc.event _ (mem_univ _) (reads _ _ _) (fun k hk' ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨r, hr⟩ := hk k
      exact ⟨_, zfNat_mem_omega r.1, _, zfNat_mem_omega r.2, np r, mem_univ _, rfl,
        admitsAt_iff.mpr hr⟩) _ (zfNat_mem_omega m)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨_, -, _, -, n, hn, r, hr, _, -, _, -, rfl, rfl, he⟩ := h.left _ hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
    obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨k, (zfNat_mem_iff.mp hmk).le, ?_⟩
    rw [(hT.left δ k (n, r)).mp hp]
    exact admitsAt_iff.mp ha
  · obtain ⟨z, -, hz, ht⟩ := hc.part_mem _ (mem_univ _) (reads _ _ _) _ (zfNat_mem_omega n)
    obtain rfl := partAt_iff.mp hz
    exact (hT.right δ n _).mp ht
  · obtain ⟨m, hm, hn⟩ := hc.narrow (ov d) (val_mem d)
      (hd.lt_or_eq.imp val_mem_val.mpr fun h ↦ congrArg ov h)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [eventually_gt_atTop m] with k hk hkn
    refine hT.small h (hn _ (zfNat_mem_omega k) (zfNat_mem_iff.mpr hk) _ (zfNat_mem_omega _) _
      (zfNat_mem_omega ((T d).1 k).2) _ (mem_univ _) rfl ((hT.left d k _).mpr rfl) ?_)
    exact hkn.lt_or_eq.imp zfNat_mem_iff.mpr fun h ↦ congrArg zfNat h

/-- **If the internal form of the fan guessing principle holds in the universe, then the principle
holds.** -/
theorem FanGuessingIn.fanGuessing (h : FanGuessingIn (Set.univ : Set ZFSet.{0})) :
    FanGuessing := by
  intro Q
  obtain ⟨S, -, V, -, hG, hS⟩ := h (encQ Q) (mem_univ _) fun δ hδ h _ c _ c' _ hc hc' ↦ by
    obtain ⟨δ, rfl⟩ := (mem_aleph1 δ).mp hδ
    exact encQ_unique Q hc hc'
  obtain ⟨T, hT⟩ := exists_codes hG
  refine ⟨T, fun f x g ↦ ?_⟩
  have hsub (p : Point) : enc ov {a | p a = true} ⊆ aleph1In U := fun z hz ↦ by
    obtain ⟨a, -, rfl⟩ := mem_enc.mp hz
    exact val_mem a
  obtain ⟨δ, hδ, ⟨ξ, hξ, -⟩, hcl, hc⟩ := hS _ (mem_univ _) (hsub f) _ (mem_univ _) (hsub x)
    (graphCode ov ov g) (mem_univ _) (isFunc_graphCode val_injective mem_aleph1 mem_aleph1 g)
  obtain ⟨δ, rfl⟩ := (mem_aleph1 δ).mp hδ
  obtain ⟨η, hη, -⟩ := SplittingCompacta.mem_val.mp hξ
  obtain ⟨h₁, h₂⟩ := hT.restricts hG δ
  refine ⟨δ, ⟨η, hη⟩, fun a ha ↦ val_mem_val.mp (hcl _ (val_mem_val.mpr ha) _ (val_mem _)
    ((mem_graphCode val_injective val_injective).mpr rfl)), hT.isCorrect hG ?_⟩
  exact hc _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) _
    (mem_univ _) h₁ h₂ rfl rfl (ZFSet.mem_range.mpr ⟨(δ, T), rfl⟩)

end TopologyByExample.Forcing.Capturing
