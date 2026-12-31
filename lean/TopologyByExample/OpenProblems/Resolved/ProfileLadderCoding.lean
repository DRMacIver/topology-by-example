/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Coded
import Mathlib.Tactic

/-!
# Reading all the reals from one coordinate of the ladder forcing

Fusion decides any given name for a subset of ω. The coordinate naming the empty
set of tips can record its bits on a fresh row, with no effect on the eventual
requirements along the existing ladders. We also retain an enumeration of each
initial segment of the index set.

The translation into set-theoretic codes adapts Deklan Webster's `LadderCones.Poset`,
written by Claude Opus 5.6 (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
namespace TopologyByExample.LadderCones.Reading
open Forcing (zfNat zfNat_mem_iff)

noncomputable section

def bit (r : Cnd Om) (b : Om) (n : ℕ) : Prop :=
  ∃ y, r.val.val Crd.leaf = some y ∧ b < y.h ∧ y.f (b, n) ≠ none

theorem bit_mono (r s : Cnd Om) (h : s ≤ r) (b : Om) (n : ℕ) : bit r b n → bit s b n := by
  rintro ⟨y, hy, hb, hn⟩
  obtain ⟨x, hx, hh, hxy⟩ := (le_def.1 h).2 Crd.leaf y hy
  exact ⟨x, hx, hb.trans_le hh, by rw [hxy (b, n) hb]; exact hn⟩

/-- The ladder forcing decides the bits of any given downward name simultaneously. -/
public theorem decide_bits (S : Cnd Om → ℕ → Prop)
    (hs : ∀ p r, r ≤ p → ∀ n, S p n → S r n) (p : Cnd Om) :
    ∃ q ≤ p, ∀ r ≤ q, ∀ n, S q n ↔ S r n := by
  let D (n : ℕ) (z : Cnd Om) := S z n ∨ ∀ r ≤ z, ¬ S r n
  have hd (n : ℕ) (z : Cnd Om) : ∃ r ≤ z, D n r := by
    by_cases h : ∃ r ≤ z, S r n
    · obtain ⟨r, h, h'⟩ := h
      exact ⟨r, h, Or.inl h'⟩
    · exact ⟨z, le_rfl, Or.inr fun r hr hr' ↦ h ⟨r, hr, hr'⟩⟩
  have hr (z : Cnd Om) (c : Crd Om) (hc : c ∈ supp z.val) :
      ∃ t : Cnd Om, t ≤ z ∧ ∃ y, t.val.val c = some y ∧ z.val.ht ≤ y.h := by
    obtain ⟨s, hs, hsz, -, h⟩ := (z.property.good c hc).raises _ z.property
      (z.val.ht, 0) none (fun x hx ↦ z.property.h_le c x hx)
    obtain ⟨y, hy, hy', -⟩ := h
    exact ⟨⟨s, hs⟩, hsz, y, hy, hy'⟩
  have hg (z : Cnd Om) : ∃ t : Cnd Om, t ≤ z ∧ z.val.ht < t.val.ht := by
    obtain ⟨γ, hγ⟩ := exists_gt' z.val.ht
    obtain ⟨ht, htz⟩ := z.property.lift hγ.le
    exact ⟨⟨_, ht⟩, htz, hγ⟩
  obtain ⟨z, hz, -, hm, q, hq, hqz, -⟩ :=
    fusion (Z := Cnd Om) Subtype.val (fun z ↦ z.property) (fun a b ↦ b ≤ a)
      (fun _ _ _ h h' ↦ h'.trans h) (fun _ _ h ↦ h) D hd hr hg p
  let t : Cnd Om := ⟨q, hq⟩
  refine ⟨t, show t ≤ p from hz ▸ (show t ≤ z 0 from hqz 0),
    fun r hrt n ↦ ⟨hs t r hrt n, fun hn ↦ ?_⟩⟩
  obtain ⟨s, hd', -, h⟩ := hm n
  have hts : t ≤ s := (show t ≤ z (n + 1) from hqz _).trans h
  exact hs s t hts n (hd'.resolve_right fun h' ↦ h' r (hrt.trans hts) hn)

theorem write_bits (p : Cnd Om) (S : ℕ → Prop) :
    ∃ q ≤ p, ∃ b, ∀ r ≤ q, ∀ n, S n ↔ bit r b n := by
  classical
  let b := p.val.ht
  obtain ⟨γ, hγ⟩ := exists_gt' b
  let r : Raw Om (Crd Om) := ⟨γ, p.val.fr, p.val.val⟩
  obtain ⟨hr, hrp⟩ := p.property.lift hγ.le
  let f (i : Lev Om) :=
    if i.1 = b then (if S i.2 then some b else none)
    else if h : ∃ y, p.val.val Crd.leaf = some y ∧ i.1 < y.h then h.choose.f i
    else none
  let x : Fn Om := ⟨γ, f⟩
  have hold (y) (hy : p.val.val Crd.leaf = some y) (i : Lev Om) (hi : i.1 < y.h) :
      f i = y.f i := by
    have hne : i.1 ≠ b := (hi.trans_le (p.property.h_le _ _ hy)).ne
    have hex : ∃ y, p.val.val Crd.leaf = some y ∧ i.1 < y.h := ⟨y, hy, hi⟩
    simp only [f, hne, hex, ↓reduceIte, ↓reduceDIte]
    exact congrArg (fun z : Fn Om ↦ z.f i)
      (Option.some_inj.1 (hex.choose_spec.1.symm.trans hy))
  have hv : ValLe (some x) (r.val Crd.leaf) :=
    fun y hy ↦ ⟨x, rfl, (p.property.h_le _ _ hy).trans hγ.le, hold y hy⟩
  have hset (a : Om) (ha : Tip r a) (_hle : a ≤ x.h) : Settled Crd.leaf x r a := by
    by_cases h : ∃ y, p.val.val Crd.leaf = some y ∧ a ≤ y.h
    · obtain ⟨y, hy, h⟩ := h
      exact (p.property.settled Crd.leaf y hy a ha h).mono Good.leaf p.property.frame
        (leOn_of_le hrp _) (h.trans (p.property.h_le _ _ hy)) (fun i hi ↦
          hold y hy i (hi.trans_le h))
    have hf : {i : Lev Om | p.val.fr a i ≠ none ∧
        ∃ y, p.val.val Crd.leaf = some y ∧ i.1 < y.h}.Finite := by
      cases hy : p.val.val Crd.leaf with
      | none => simp
      | some y =>
        have hlt : y.h < a := lt_of_not_ge fun hn ↦ h ⟨y, hy, hn⟩
        refine (p.property.frame.fin a y.h hlt).subset fun i hi ↦ ⟨hi.1, ?_⟩
        obtain ⟨y', he, h'⟩ := hi.2
        cases he
        exact h'.le
    obtain ⟨l, hl⟩ := (hf.image Prod.snd).bddAbove
    refine ⟨false, rfl, l + 1, fun i w hw hi ↦ ⟨by simp, fun _ ↦ ?_⟩⟩
    have hne : i.1 ≠ b := ((p.property.frame.lt a i w hw).trans_le
      (p.property.frame.le a i w hw)).ne
    have hfr : p.val.fr a i ≠ none := by
      rw [show p.val.fr a i = some w from hw]
      simp
    have hn : ¬ ∃ y, p.val.val Crd.leaf = some y ∧ i.1 < y.h := fun hh ↦
      (Nat.not_succ_le_self l) (hi.trans (hl ⟨i, ⟨hfr, hh⟩, rfl⟩))
    simp [x, f, hne, hn]
  have hq := hr.set Good.leaf hv le_rfl hset
  let q : Cnd Om := ⟨r.set Crd.leaf x, hq⟩
  refine ⟨q, (set_le hv).trans hrp, b, fun t ht n ↦ ?_⟩
  obtain ⟨y, hy, hh, hy'⟩ :=
    (le_def.1 ht).2 Crd.leaf x (show q.val.val Crd.leaf = some x from set_self _ _ _)
  have hbit : bit t b n ↔ y.f (b, n) ≠ none := by
    refine ⟨?_, fun hn ↦ ⟨y, hy, hγ.trans_le hh, hn⟩⟩
    rintro ⟨y', hy', -, hne⟩
    cases hy.symm.trans hy'
    exact hne
  rw [hbit, hy' (b, n) hγ]
  by_cases h : S n <;> simp [x, f, h]

def initial (O : ZFSet.{0}) : Prop :=
  ∀ a ∈ O, ∀ b ∈ O, b ∈ a ∨ b = a ∨ a ∈ b

def small (w O I : ZFSet.{0}) : Prop :=
  initial O ∧ ∀ a ∈ O, ∀ b ∈ O, b ∈ a →
    ∃ n ∈ w, trip a b n ∈ I ∧ ∀ c ∈ O, trip a c n ∈ I → b = c

def hit (w P L O E W q : ZFSet.{0}) : Prop :=
  ∃ a ∈ O, ∀ r ∈ P, ZFSet.pair r q ∈ L → ∀ n ∈ w,
    (ZFSet.pair r n ∈ W ↔ trip r a n ∈ E)

def reads (T : Set ZFSet.{0}) (w P L O E : ZFSet.{0}) : Prop :=
  (∀ p ∈ P, ∀ r ∈ P, ZFSet.pair r p ∈ L →
    ∀ a ∈ O, ∀ n ∈ w, trip p a n ∈ E → trip r a n ∈ E) ∧
  ∀ W ∈ T, Down P L w W → ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ L ∧ hit w P L O E W q

theorem small_oc : ∃ I, small ZFSet.omega Oc I := by
  have hc (a : Om) : ∃ f : Om → ℕ, Set.InjOn f (Iic a) := by
    have := (om_countable a).to_subtype
    obtain ⟨e, he⟩ := Countable.exists_injective_nat (Iic a)
    classical
    exact ⟨fun b ↦ if h : b ≤ a then e ⟨b, h⟩ else 0,
      fun b hb c hc h ↦ congrArg Subtype.val (show (⟨b, hb⟩ : Iic a) = ⟨c, hc⟩ from
        he (by simpa [show b ≤ a from hb, show c ≤ a from hc] using h))⟩
  choose f hf using hc
  let c : Om × Om × ℕ → ZFSet.{0} := fun p ↦ trip (oc p.1) (oc p.2.1) (zfNat p.2.2)
  have hinj : Function.Injective c := by
    rintro ⟨a, b, n⟩ ⟨a', b', n'⟩ h
    simp only [c, trip, ZFSet.pair_inj, oc_inj, nat_inj] at h
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)
  let I := cset c fun p ↦ p.2.1 ≤ p.1 ∧ f p.1 p.2.1 = p.2.2
  have hi (a b : Om) (n : ℕ) : trip (oc a) (oc b) (zfNat n) ∈ I ↔
      b ≤ a ∧ f a b = n := cset_mem hinj (x := (a, b, n))
  refine ⟨I, ?_⟩
  simp only [small, initial, forall_oc, exists_om, oc_mem, oc_inj, hi]
  exact ⟨fun a b ↦ lt_trichotomy b a, fun a b h ↦
    ⟨f a b, ⟨h.le, rfl⟩, fun c hc ↦ hf a h.le hc.1 hc.2.symm⟩⟩

theorem has_reads {c : Cnd Om → ZFSet.{0}} (hc : Function.Injective c) :
    ∃ E, reads univ ZFSet.omega (cset c fun _ ↦ True) (cle c (· ≤ ·)) Oc E := by
  let d : Cnd Om × Om × ℕ → ZFSet.{0} := fun p ↦ trip (c p.1) (oc p.2.1) (zfNat p.2.2)
  have hinj : Function.Injective d := by
    rintro ⟨a, b, n⟩ ⟨a', b', n'⟩ h
    simp only [d, trip, ZFSet.pair_inj, oc_inj, nat_inj] at h
    exact Prod.ext (hc h.1) (Prod.ext h.2.1 h.2.2)
  let E := cset d fun p ↦ bit p.1 p.2.1 p.2.2
  have he (p : Cnd Om) (b : Om) (n : ℕ) : trip (c p) (oc b) (zfNat n) ∈ E ↔ bit p b n :=
    cset_mem hinj (x := (p, b, n))
  refine ⟨E, ?_, fun W _ hW ↦ ?_⟩
  · simp only [forall_cd, forall_om, he, mem_cle hc]
    exact bit_mono
  · simp only [Down, forall_cd, forall_om, mem_cle hc] at hW
    simp only [hit, forall_cd, exists_cd, forall_om, mem_cle hc, he]
    intro p
    obtain ⟨s, hs, h⟩ := decide_bits (fun p n ↦ ZFSet.pair (c p) (zfNat n) ∈ W) hW p
    obtain ⟨q, hq, b, hb⟩ := write_bits s fun n ↦ ZFSet.pair (c s) (zfNat n) ∈ W
    exact ⟨q, hq.trans hs, b, fun r hr n ↦ (h r (hr.trans hq) n).symm.trans (hb r hr n)⟩


theorem forcing_with_reads :
    ∃ P L o H E, ForcingAt univ ZFSet.omega P L o Oc H ∧ reads univ ZFSet.omega P L Oc E := by
  obtain ⟨c, hc⟩ := exists_code (Cnd Om)
  obtain ⟨o, ho, htop⟩ := exists_top (Ω := Om)
  obtain ⟨E, hE⟩ := has_reads hc
  let H := cH c fun r b a β k n ↦ Pre r.val b a β k n
  have hlev : ∀ (r : Cnd Om) a β k, OnLev ZFSet.omega (At H (c r)) (oc a) (oc β)
      (zfNat k) ↔ r.val.fr a (β, k) ≠ none := fun r a β k ↦ by
    rw [OnLev, exists_om, ← exists_pre r.property]
    simp only [H, mem_cH hc]
  have htip : ∀ (r : Cnd Om) a, IsTip Oc ZFSet.omega (At H (c r)) (oc a) ↔ Tip r.val a :=
    fun r a ↦ by simp only [IsTip, exists_oc, exists_om, hlev, Tip, Prod.exists]
  refine ⟨_, _, c ⟨o, ho⟩, H, E, ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩, hE⟩
  · exact (cset_mem hc).2 trivial
  · intro z hz
    obtain ⟨⟨x, y⟩, -, rfl⟩ := mem_cset.1 hz
    exact ⟨_, (cset_mem hc).2 trivial, _, (cset_mem hc).2 trivial, rfl⟩
  · simp only [forall_cd, mem_cle hc]
    exact fun r ↦ le_rfl
  · simp only [forall_cd, mem_cle hc]
    exact fun p q r h h' ↦ h.trans h'
  · simp only [forall_cd, mem_cle hc]
    exact fun r ↦ htop r.val r.property
  · simp only [NameOK, Coh, Lad, forall_cd, forall_om, exists_oc, exists_om, hlev, htip,
      H, mem_cH hc, mem_cle hc, oc_inj, nat_inj, zfNat_mem_iff]
    intro r
    refine ⟨fun b a β k n h ↦ ?_, ⟨fun a β k β' h h' ↦ ?_, fun a h l ↦ ?_⟩, fun s hs ↦
      ⟨fun b a β k n h ↦ pre_mono r.property hs h, fun a h β k n h' ↦
        pre_complete r.property hs h h'⟩⟩
    · obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := pre_coh r.property h
      refine ⟨h₁, (exists_pre r.property).1 h₂, h₃, h₄, fun c m ↦ ?_⟩
      rw [h₅ c m, le_iff_lt_or_eq]
    · exact congrArg Prod.fst (r.property.frame.uniq a (β', k) (β, k) h' h rfl)
    · obtain ⟨⟨β, k⟩, hk, h⟩ := r.property.frame.unb a h (l + 1)
      exact ⟨β, k, hk, h⟩
  · intro S _ hS
    simp only [Down, forall_cd, mem_cle hc] at hS
    obtain ⟨F, hF, hF'⟩ := exists_selection (fun r a ↦ ZFSet.pair (c r) (oc a) ∈ S)
      fun r s δ h hs ↦ hS r s hs δ h
    refine ⟨cF c F, trivial, ?_⟩
    simp only [NameSel, Correct, forall_cd, exists_cd, forall_om, exists_om, hlev, htip,
      H, mem_cH hc, mem_cF hc, mem_cle hc, oc_inj, zfNat_mem_iff]
    exact ⟨fun r β k b h ↦ hF r β k b h, hF'⟩
  · intro g _ _
    simp only [Catches, forall_cd, exists_cd, forall_om, hlev, htip, mem_cle hc, oc_mem]
    exact fun p ↦ exists_catch (fun r a β k ↦
      ZFSet.pair (c r) (trip (oc a) (oc β) (zfNat k)) ∈ g) p

end
end TopologyByExample.LadderCones.Reading
