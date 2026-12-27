/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.OpenProblems.Resolved.FanFinite
public import TopologyByExample.OpenProblems.Resolved.FanNormal

/-!
# Chains of bounds inside a transitive model

We express inside a transitive model that a Cohen condition with coordinates in a set `S`
decides, together with conditions off `S`, a finite set up to finitely many values, in such a way
that finitely many decisions of this kind are always compatible. The translation to finite sets of
bits shows that such conditions are dense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {lam : ZFSet.{u}} (hl : lam ∈ M)

/-- The set of all bits. -/
abbrev bits (lam : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod (ZFSet.prod lam ZFSet.omega) (zfNat 2)

/-- A decision relation for finite sets of ordinals, depending on a condition, a small set and
an ordinal. -/
structure Deciding (M : Set ZFSet.{u}) [TransitiveModel M] {lam : ZFSet.{u}} (hl : lam ∈ M)
    (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (I p₀ : ZFSet.{u}) : Prop where
  /-- The relation is definable. -/
  definable : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))
  /-- Decisions persist. -/
  mono : ∀ {q q' S y v}, D q S y v → q ⊆ q' → D q' S y v
  /-- Below the given condition everything can be decided. -/
  dense : ∀ S ∈ I, ∀ y ∈ lam, ∀ q ∈ (cohenPoset M lam hl).P, p₀ ⊆ q →
    ∃ q' ∈ (cohenPoset M lam hl).P, q ⊆ q' ∧
      ∃ v ∈ M, IsFiniteIn M v ∧ v ⊆ lam ∧ D q' S y v

variable (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)

/-- All extensions of `r` and `t` decide a finite set whose elements in `S` satisfy `V`. -/
def Dec (S y r : ZFSet.{u}) (V : ZFSet.{u} → Prop) (t : ZFSet.{u}) : Prop :=
  ∃ v ∈ M, IsFiniteIn M v ∧ v ⊆ lam ∧ (∀ x ∈ S, x ∈ v → V x) ∧
    ∀ q ∈ (cohenPoset M lam hl).P, r ⊆ q → t ⊆ q → D q S y v

/-- No bit of the condition has its coordinate in `S`. -/
def Off (S t : ZFSet.{u}) : Prop := ∀ z ∈ t, ¬BitOn S z

/-- Conditions off `S` of size at most `N` are compatible with decisions of size at most `s`. -/
def ReachIn (S y r : ZFSet.{u}) (V : ZFSet.{u} → Prop) (N s : ZFSet.{u}) : Prop :=
  ∀ t ∈ (cohenPoset M lam hl).P, Off S t → HasInjectionIn M t N →
    ∃ w ∈ (cohenPoset M lam hl).P, t ⊆ w ∧ Off S w ∧
      ∃ t' ∈ (cohenPoset M lam hl).P, t' ⊆ w ∧ HasInjectionIn M t' s ∧ Dec hl D S y r V t'

/-- The chain of bounds inside the model. -/
def ChainIn (n : ℕ) (S y r : ZFSet.{u}) (V : ZFSet.{u} → Prop) : ℕ → ZFSet.{u} → Prop
  | 0, _ => True
  | l + 1, s => ∃ s' ∈ ZFSet.omega, s ⊆ s' ∧
      ReachIn hl D S y r V (pairNat (zfNat n) s) s' ∧ ChainIn n S y r V l s'

variable {D}

private theorem subset_def (i j : ℕ) : DefinablePred M (fun ρ ↦ ρ i ⊆ ρ j) :=
  (Delta0Pred.subset trans nonempty i j).toDefinable

theorem dec_def (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M (fun ρ ↦ Dec hl D (ρ 0) (ρ 1) (ρ 2) (· ∈ ρ 3) (ρ 4)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  refine DefinablePred.ex ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and
    (((Delta0Pred.subset ht hn 1 0).toDefinable.spec hl).and
      ((DefinablePred.ball ht 1 ((DefinablePred.mem hn 0 1).imp (DefinablePred.mem hn 0 5))).and
        (DefinablePred.ball_const ht (cohenPoset M lam hl).P_mem
          ((subset_def 4 0).imp ((subset_def 6 0).imp
            (hD.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1))))))))

theorem off_def : Definable2 M Off :=
  DefinablePred.ball trans 1 (bitOn_def.reindex (fun | 0 => 1 | _ => 0)).not

private theorem inj_def (i j : ℕ) : DefinablePred M (fun ρ ↦ HasInjectionIn M (ρ i) (ρ j)) :=
  DefinablePred.ex (Delta0Pred.isInjection trans nonempty (i + 1) (j + 1) 0).toDefinable

theorem reachIn_def (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M (fun ρ ↦ ReachIn hl D (ρ 0) (ρ 1) (ρ 2) (· ∈ ρ 3) (ρ 4) (ρ 5)) := by
  have ht := trans (M := M)
  have hP := (cohenPoset M lam hl).P_mem
  exact DefinablePred.ball_const ht hP
    ((off_def.reindex (fun | 0 => 1 | _ => 0)).imp ((inj_def 0 5).imp
      (DefinablePred.bex_const ht hP ((subset_def 1 0).and
        ((off_def.reindex (fun | 0 => 2 | _ => 0)).and
          (DefinablePred.bex_const ht hP ((subset_def 0 1).and ((inj_def 0 8).and
            ((dec_def hl hD).reindex
              (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | _ => 0))))))))))

theorem chainIn_def (hD : DefinablePred M (fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3))) (n l : ℕ) :
    DefinablePred M (fun ρ ↦ ChainIn hl D n (ρ 0) (ρ 1) (ρ 2) (· ∈ ρ 3) l (ρ 4)) := by
  have ht := trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hnM := ht hw (zfNat_mem_omega n)
  induction l with
  | zero => exact DefinablePred.top nonempty
  | succ l ih =>
    have hp : DefinablePred M (fun ρ ↦ ρ 0 = pairNat (zfNat n) (ρ 1)) :=
      (definable3_pairNat.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).spec hnM
    have hr : DefinablePred M (fun ρ ↦ ReachIn hl D (ρ 1) (ρ 2) (ρ 3) (· ∈ ρ 4)
        (pairNat (zfNat n) (ρ 5)) (ρ 0)) := by
      refine (DefinablePred.ex ((hp.reindex (fun | 0 => 0 | _ => 6)).and
        ((reachIn_def hl hD).reindex
          (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 0 | _ => 1)))).of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨N, _, he, hr⟩
        change N = pairNat (zfNat n) (ρ 5) at he
        subst he
        exact hr
      · exact fun hr ↦ ⟨_, pairNat_mem hnM (hρ 5), rfl, hr⟩
    exact DefinablePred.bex_const ht hw ((subset_def 5 0).and (hr.and
      (ih.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0))))

/-! ### Translation to finite sets of bits -/

/-- Exchange the value of a bit. -/
def flip (z : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ a, z = ZFSet.pair a ∅ then ZFSet.pair h.choose (zfNat 1)
  else if h : ∃ a, z = ZFSet.pair a (zfNat 1) then ZFSet.pair h.choose ∅ else z

theorem zfNat_one_ne : zfNat.{u} 1 ≠ ∅ := fun h ↦ by
  have := zfNat_injective (h.trans (show (∅ : ZFSet.{u}) = zfNat 0 from rfl))
  omega

theorem flip_zero (a : ZFSet.{u}) : flip (ZFSet.pair a ∅) = ZFSet.pair a (zfNat 1) := by
  have h : ∃ b, ZFSet.pair a ∅ = ZFSet.pair b ∅ := ⟨a, rfl⟩
  rw [flip, dite_eq_left h, ← (ZFSet.pair_inj.mp h.choose_spec).1]

theorem flip_one (a : ZFSet.{u}) : flip (ZFSet.pair a (zfNat 1)) = ZFSet.pair a ∅ := by
  have h : ∃ b, ZFSet.pair a (zfNat.{u} 1) = ZFSet.pair b (zfNat 1) := ⟨a, rfl⟩
  rw [flip, dite_eq_right, dite_eq_left h, ← (ZFSet.pair_inj.mp h.choose_spec).1]
  rintro ⟨b, hb⟩
  exact zfNat_one_ne (ZFSet.pair_inj.mp hb).2

theorem mem_two {b : ZFSet.{u}} (hb : b ∈ zfNat.{u} 2) : b = ∅ ∨ b = zfNat 1 := by
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
  · exact .inr rfl
  · rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
    · exact .inl rfl
    · exact (ZFSet.notMem_empty _ hb).elim

theorem zero_mem_two : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega : 0 < 2)

theorem one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)

theorem bitOn_pair {S a b b' : ZFSet.{u}} (hb' : b' ∈ zfNat.{u} 2)
    (h : BitOn S (ZFSet.pair a b)) : BitOn S (ZFSet.pair a b') := by
  obtain ⟨ξ, hξ, m, hm, c, _, he⟩ := h
  exact ⟨ξ, hξ, m, hm, b', hb', by rw [(ZFSet.pair_inj.mp he).1]⟩

/-- The bits off `S`. -/
def OffBit (lam S z : ZFSet.{u}) : Prop := z ∈ bits lam ∧ ¬BitOn S z

theorem offBits (lam S : ZFSet.{u}) : Bits (OffBit lam S) flip where
  closed z hz := by
    obtain ⟨hz, ho⟩ := hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    rcases mem_two hb with rfl | rfl
    · rw [flip_zero]
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, one_mem_two⟩, fun h ↦ ho (bitOn_pair zero_mem_two h)⟩
    · rw [flip_one]
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, zero_mem_two⟩, fun h ↦ ho (bitOn_pair one_mem_two h)⟩
  invol z hz := by
    obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz.1
    rcases mem_two hb with rfl | rfl
    · rw [flip_zero, flip_one]
    · rw [flip_one, flip_zero]
  ne z hz he := by
    obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz.1
    rcases mem_two hb with rfl | rfl
    · rw [flip_zero] at he
      exact zfNat_one_ne (ZFSet.pair_inj.mp he).2
    · rw [flip_one] at he
      exact zfNat_one_ne (ZFSet.pair_inj.mp he).2.symm

/-- The finite set of members of a set. -/
def Same (t : ZFSet.{u}) (T : Finset ZFSet.{u}) : Prop := ∀ x, x ∈ t ↔ x ∈ T

theorem Same.ncard {t : ZFSet.{u}} {T : Finset ZFSet.{u}} (h : Same t T) :
    Set.ncard {x | x ∈ t} = T.card := by
  rw [show {x | x ∈ t} = (T : Set ZFSet.{u}) from Set.ext h, Set.ncard_coe_finset]

theorem Same.inj {t : ZFSet.{u}} {T : Finset ZFSet.{u}} (h : Same t T) (ht : t ∈ M) {k : ℕ} :
    HasInjectionIn M t (zfNat k) ↔ T.card ≤ k := by
  rw [hasInjectionIn_zfNat ht, h.ncard, and_iff_right]
  rw [show {x | x ∈ t} = (T : Set ZFSet.{u}) from Set.ext h]
  exact T.finite_toSet

/-- A subset of a condition is a condition. -/
theorem sub_condition {p q : ZFSet.{u}} (hp : p ∈ (cohenPoset M lam hl).P) (hq : q ∈ M)
    (hs : q ⊆ p) : q ∈ (cohenPoset M lam hl).P := by
  obtain ⟨hpM, hsub, hf, hfin⟩ := (mem_cohenPoset_P hl).mp hp
  refine (mem_cohenPoset_P hl).mpr ⟨hq, fun x hx ↦ hsub (hs hx),
    ⟨fun x hx ↦ hf.1 x (hs hx), fun x y z hy hz ↦ hf.2 x y z (hs hy) (hs hz)⟩,
    isFiniteIn_of_subset (dom_mem hq) (dom_mem hpM) ?_ hfin⟩
  intro x hx
  obtain ⟨b, hb⟩ := mem_dom.mp hx
  exact mem_dom.mpr ⟨b, hs hb⟩

/-- A finite set of bits off `S` without opposite bits is a condition. -/
theorem exists_condition {S : ZFSet.{u}} {T : Finset ZFSet.{u}} (hT : Cond (OffBit lam S) flip T) :
    ∃ t ∈ (cohenPoset M lam hl).P, Same t T ∧ Off S t := by
  have hW : bits lam ∈ M := prod_mem (prod_mem hl omega_mem) (trans omega_mem (zfNat_mem_omega 2))
  obtain ⟨t, ht, hf, he⟩ := exists_isFiniteIn_of_finite (M := M) T.finite_toSet
    (fun z hz ↦ trans hW (hT.1 z hz).1)
  have hs : Same t T := he
  refine ⟨t, (mem_cohenPoset_P hl).mpr ⟨ht, fun z hz ↦ (hT.1 z ((hs z).mp hz)).1, ⟨?_, ?_⟩,
    isFiniteIn_of_finite (dom_mem ht) (finite_dom (IsFiniteIn.finite hf))⟩, hs,
    fun z hz ↦ (hT.1 z ((hs z).mp hz)).2⟩
  · intro z hz
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hT.1 z ((hs z).mp hz)).1
    exact ⟨a, b, rfl⟩
  · intro a b c hb hc
    have h₁ := (hs _).mp hb
    have h₂ := (hs _).mp hc
    have hb' := (ZFSet.pair_mem_prod.mp (hT.1 _ h₁).1).2
    have hc' := (ZFSet.pair_mem_prod.mp (hT.1 _ h₂).1).2
    rcases mem_two hb' with rfl | rfl <;> rcases mem_two hc' with rfl | rfl
    · rfl
    · exact (hT.2 _ h₁ (by rwa [flip_zero])).elim
    · exact (hT.2 _ h₁ (by rwa [flip_one])).elim
    · rfl

/-- The bits of a condition off `S`. -/
theorem exists_finset {S t : ZFSet.{u}} (ht : t ∈ (cohenPoset M lam hl).P) (ho : Off S t) :
    ∃ T, Same t T ∧ Cond (OffBit lam S) flip T := by
  have hfin := finite_bits hl ht
  obtain ⟨_, hsub, hf, _⟩ := (mem_cohenPoset_P hl).mp ht
  have hs : Same t hfin.toFinset := fun x ↦ (Set.Finite.mem_toFinset hfin).symm
  refine ⟨_, hs, fun z hz ↦ ⟨hsub ((hs z).mpr hz), ho z ((hs z).mpr hz)⟩, fun z hz hz' ↦ ?_⟩
  have h₁ := (hs _).mpr hz
  have h₂ := (hs _).mpr hz'
  obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub h₁)
  rcases mem_two hb with rfl | rfl
  · rw [flip_zero] at h₂
    exact zfNat_one_ne (hf.2 _ _ _ h₂ h₁)
  · rw [flip_one] at h₂
    exact zfNat_one_ne (hf.2 _ _ _ h₁ h₂)

/-- The decisions as properties of finite sets of bits. -/
def DecFin (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (S y r : ZFSet.{u})
    (V : ZFSet.{u} → Prop) (T : Finset ZFSet.{u}) : Prop :=
  ∃ t ∈ (cohenPoset M lam hl).P, Same t T ∧ Dec hl D S y r V t

open Classical in
theorem reachIn_iff {S y r : ZFSet.{u}} {V : ZFSet.{u} → Prop} {N s : ℕ} :
    ReachIn hl D S y r V (zfNat N) (zfNat s) ↔
      Reaches (OffBit lam S) flip (DecFin hl D S y r V) N s := by
  have hP := (cohenPoset M lam hl).P_mem
  constructor
  · intro h T hT hc
    obtain ⟨t, ht, hs, ho⟩ := exists_condition hl hT
    obtain ⟨w, hw, htw, hwo, t', ht', htw', hi, hd⟩ := h t ht ho ((hs.inj (trans hP ht)).mpr hc)
    obtain ⟨W, hsW, hW⟩ := exists_finset hl hw hwo
    obtain ⟨T', hs', _⟩ := exists_finset hl ht' (fun z hz ↦ hwo z (htw' hz))
    refine ⟨T', hW.mono fun z hz ↦ ?_, (hs'.inj (trans hP ht')).mp hi, t', ht', hs', hd⟩
    rcases Finset.mem_union.mp hz with hz | hz
    · exact (hsW z).mp (htw ((hs z).mpr hz))
    · exact (hsW z).mp (htw' ((hs' z).mpr hz))
  · intro h t ht ho hi
    obtain ⟨T, hs, hT⟩ := exists_finset hl ht ho
    obtain ⟨T', hT', hc, t', ht', hs', hd⟩ := h T hT ((hs.inj (trans hP ht)).mp hi)
    obtain ⟨w, hw, hsw, hwo⟩ := exists_condition hl hT'
    exact ⟨w, hw, fun z hz ↦ (hsw z).mpr (Finset.mem_union_left _ ((hs z).mp hz)), hwo, t', ht',
      fun z hz ↦ (hsw z).mpr (Finset.mem_union_right _ ((hs' z).mp hz)),
      (hs'.inj (trans hP ht')).mpr hc, hd⟩

/-- The growth of the bounds. -/
def growth (n s : ℕ) : ℕ := (n + s) * (n + s + 1) / 2 + n

theorem le_growth (n s : ℕ) : n * s ≤ growth n s := by
  unfold growth
  have : n * s * 2 ≤ (n + s) * (n + s + 1) := by nlinarith [mul_self_nonneg (n - s : ℤ)]
  have := (Nat.le_div_iff_mul_le (by omega : 0 < 2)).mpr this
  omega

open Classical in
theorem chainIn_iff {n l : ℕ} {S y r : ZFSet.{u}} {V : ZFSet.{u} → Prop} : ∀ {s : ℕ},
    ChainIn hl D n S y r V l (zfNat s) ↔
      Chain (OffBit lam S) flip (DecFin hl D S y r V) (growth n) l s := by
  induction l with
  | zero => exact Iff.rfl
  | succ l ih =>
    intro s
    constructor
    · rintro ⟨s', hs', hss, hr, hc⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hs'
      rw [pairNat_zfNat] at hr
      exact ⟨k, zfNat_subset_iff.mp hss, (reachIn_iff hl).mp hr, ih.mp hc⟩
    · rintro ⟨k, hk, hr, hc⟩
      refine ⟨zfNat k, zfNat_mem_omega k, zfNat_subset_iff.mpr hk, ?_, ih.mpr hc⟩
      rw [pairNat_zfNat]
      exact (reachIn_iff hl).mpr hr

/-! ### Density -/

/-- Conditions with coordinates in `S` below a given one. -/
structure OnCond (M : Set ZFSet.{u}) [TransitiveModel M] {lam : ZFSet.{u}} (hl : lam ∈ M)
    (S p : ZFSet.{u}) where
  /-- The condition. -/
  val : ZFSet.{u}
  /-- It is a condition. -/
  mem : val ∈ (cohenPoset M lam hl).P
  /-- Its coordinates are in `S`. -/
  on : ∀ z ∈ val, BitOn S z
  /-- It extends the given condition. -/
  le : p ⊆ val

instance {S p : ZFSet.{u}} : Preorder (OnCond M hl S p) where
  le r r' := r'.val ⊆ r.val
  le_refl _ _ h := h
  le_trans _ _ _ h₁ h₂ _ hz := h₁ (h₂ hz)

open Classical in
theorem decides {I p₀ S y p : ZFSet.{u}} (hD : Deciding M hl D I p₀) (hS : S ∈ I) (hI : I ∈ M)
    (hy : y ∈ lam) (hp : p₀ ⊆ p) :
    Decides (OffBit lam S) flip (fun (r : OnCond M hl S p) T (V : Finset ZFSet.{u}) ↦
      DecFin hl D S y r.val (· ∈ V) T) where
  mono := by
    rintro r r' T V V' ⟨t, ht, hs, v, hv, hf, hvl, hV, hd⟩ hr hVV
    exact ⟨t, ht, hs, v, hv, hf, hvl, fun x hx hxv ↦ hVV (hV x hx hxv),
      fun q hq hrq htq ↦ hd q hq (fun _ hz ↦ hrq (hr hz)) htq⟩
  dense := by
    intro r T hT
    have hP := (cohenPoset M lam hl).P_mem
    have hSM := trans hI hS
    obtain ⟨t, ht, hs, ho⟩ := exists_condition hl hT
    have hcomp : (cohenPoset M lam hl).Compat r.val t := by
      apply compatible_of_bits hl r.mem ht
      intro i m a b ha hb
      have hb' := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hl).mp ht).2.1 hb)).2
      exact (ho _ hb (bitOn_pair hb' (r.on _ ha))).elim
    obtain ⟨q, hq, hrq, v, hv, hf, hvl, hd⟩ := hD.dense S hS y hy _ (compatible_union hl hcomp)
      (fun z hz ↦ ZFSet.mem_union.mpr (.inl (r.le (hp hz))))
    have hqM := trans hP hq
    have d₁ : Definable1 M (BitOn S) := bitOn_def.spec hSM
    have d₂ : Definable1 M (fun z ↦ ¬BitOn S z) := d₁.not
    have h₁ : ZFSet.sep (BitOn S) q ∈ M := sep_mem_of_definable d₁ hqM
    have h₂ : ZFSet.sep (fun z ↦ ¬BitOn S z) q ∈ M := sep_mem_of_definable d₂ hqM
    have hq₂ := sub_condition hl hq h₂ ZFSet.sep_subset
    let r' : OnCond M hl S p := ⟨_, sub_condition hl hq h₁ ZFSet.sep_subset,
      fun z hz ↦ (ZFSet.mem_sep.mp hz).2, fun z hz ↦ ZFSet.mem_sep.mpr
        ⟨hrq (ZFSet.mem_union.mpr (.inl (r.le hz))), r.on z (r.le hz)⟩⟩
    obtain ⟨T', hs', hT'⟩ := exists_finset hl hq₂ (S := S) (fun z hz ↦ (ZFSet.mem_sep.mp hz).2)
    have hfv := IsFiniteIn.finite hf
    refine ⟨r', fun z hz ↦ ZFSet.mem_sep.mpr ⟨hrq (ZFSet.mem_union.mpr (.inl hz)), r.on z hz⟩,
      T', fun z hz ↦ (hs' z).mp (ZFSet.mem_sep.mpr
        ⟨hrq (ZFSet.mem_union.mpr (.inr ((hs z).mpr hz))), ho z ((hs z).mpr hz)⟩), hT',
      hfv.toFinset, _, hq₂, hs', v, hv, hf, hvl,
      fun x _ hx ↦ (Set.Finite.mem_toFinset hfv).mpr hx, fun q' _ h₁ h₂ ↦ hD.mono hd ?_⟩
    intro z hz
    by_cases hb : BitOn S z
    · exact h₁ (ZFSet.mem_sep.mpr ⟨hz, hb⟩)
    · exact h₂ (ZFSet.mem_sep.mpr ⟨hz, hb⟩)

/-- Conditions with coordinates in `S` that carry a chain of bounds are dense. -/
theorem exists_chainIn {I p₀ S y p : ZFSet.{u}} (hD : Deciding M hl D I p₀) (hS : S ∈ I)
    (hI : I ∈ M) (hSl : S ⊆ lam) (hy : y ∈ lam) (hpP : p ∈ (cohenPoset M lam hl).P)
    (hp : p₀ ⊆ p) (hon : ∀ z ∈ p, BitOn S z) (n : ℕ) :
    ∃ r ∈ (cohenPoset M lam hl).P, p ⊆ r ∧ (∀ z ∈ r, BitOn S z) ∧
      ∃ v ∈ M, IsFiniteIn M v ∧ (∀ x ∈ v, x ∈ S) ∧
        ChainIn hl D n S y r (· ∈ v) n (zfNat 0) := by
  classical
  obtain ⟨r, _, V, hc⟩ := exists_chain (offBits lam S) (decides hl hD hS hI hy hp) (growth n) n 0
    ⟨p, hpP, hon, fun _ h ↦ h⟩
  obtain ⟨v, hv, hf, hvV⟩ := exists_isFiniteIn_of_finite (M := M) (s := {x | x ∈ V ∧ x ∈ S})
    (V.finite_toSet.subset fun x hx ↦ hx.1) (fun x hx ↦ trans hl (hSl hx.2))
  refine ⟨r.val, r.mem, r.le, r.on, v, hv, hf, fun x hx ↦ ((hvV x).mp hx).2,
    (chainIn_iff hl).mpr (hc.mono ?_)⟩
  rintro T ⟨t, ht, hs, v', hv', hf', hvl, hV, hd⟩
  exact ⟨t, ht, hs, v', hv', hf', hvl, fun x hx hxv ↦ (hvV x).mpr ⟨hV x hx hxv, hx⟩, hd⟩

/-- Finitely many decisions given by chains of bounds are compatible with each other and with
every condition whose coordinates are in `S`. -/
theorem common_decision {S g : ZFSet.{u}} {n : ℕ} {y r v : Fin n → ZFSet.{u}}
    (hg : g ∈ (cohenPoset M lam hl).P) (hon : ∀ z ∈ g, BitOn S z) (hr : ∀ i, r i ⊆ g)
    (hc : ∀ i, ChainIn hl D n S (y i) (r i) (· ∈ v i) n (zfNat 0)) :
    ∃ q ∈ (cohenPoset M lam hl).P, g ⊆ q ∧ ∀ i, ∃ v' ∈ M, IsFiniteIn M v' ∧ v' ⊆ lam ∧
      (∀ x ∈ S, x ∈ v' → x ∈ v i) ∧ D q S (y i) v' := by
  classical
  obtain ⟨T, hT, h⟩ := exists_common (le_growth n) fun i ↦ (chainIn_iff hl).mp (hc i)
  obtain ⟨t, ht, hs, ho⟩ := exists_condition hl hT
  have hcomp : (cohenPoset M lam hl).Compat g t := by
    apply compatible_of_bits hl hg ht
    intro i m a b ha hb
    have hb' := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hl).mp ht).2.1 hb)).2
    exact (ho _ hb (bitOn_pair hb' (hon _ ha))).elim
  have hq := compatible_union hl hcomp
  refine ⟨_, hq, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), fun i ↦ ?_⟩
  obtain ⟨T', hT', t', _, hs', v', hv', hf, hvl, hV, hd⟩ := h i
  exact ⟨v', hv', hf, hvl, hV, hd _ hq (fun z hz ↦ ZFSet.mem_union.mpr (.inl (hr i hz)))
    fun z hz ↦ ZFSet.mem_union.mpr (.inr ((hs z).mpr (hT' ((hs' z).mp hz))))⟩

end TopologyByExample.OpenProblems.Resolved.FanReflection
