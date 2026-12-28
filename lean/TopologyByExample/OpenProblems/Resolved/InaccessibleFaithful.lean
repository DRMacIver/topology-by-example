/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.MeagreCovering
public import TopologyByExample.Forcing.Ambient.Poset
public import TopologyByExample.Forcing.CohenSymmetry.Coding
public import TopologyByExample.OpenProblems.Resolved.InaccessibleModel
public import TopologyByExample.OpenProblems.Resolved.ScheepersInaccessible

/-!
# The regular limit continuum with matching, in the universe

In the universe of all sets the internal principle says that the continuum has a well-order whose
initial segments are small, of unbounded sizes, and admit no cofinal functions, and that small
families of functions have a common match. It follows that the continuum is a regular limit
cardinal equal to the covering number of the meagre ideal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

/-- The initial segment below a point. -/
@[expose] def Below {I : Type} (r : I → I → Prop) (a : I) : Set I := {x | r x a}

/-- Some well-ordered set of the size of the continuum has small initial segments of unbounded
sizes, no function from an initial segment is cofinal, and every family of functions on the
natural numbers indexed by an initial segment has a common match. -/
@[expose] def RegularLimitContinuum : Prop :=
  ∃ (I : Type) (r : I → I → Prop), IsWellOrder I r ∧ #I = 𝔠 ∧ (∀ a, #(Below r a) < 𝔠) ∧
    (∀ a, ∃ b, #(Below r a) < #(Below r b)) ∧
    (∀ a, ∀ f : Below r a → I, ∃ b, ∀ x, r (f x) b) ∧
    ∀ a, ∀ F : Below r a → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ x, ∃ n, g n = F x n

/-- The principle gives a regular limit continuum equal to the covering number of the meagre
ideal. -/
theorem inaccessibleCovering (h : RegularLimitContinuum) :
    ScheepersDenseGame.InaccessibleCovering := by
  obtain ⟨I, r, hr, hI, hsmall, hlim, hbd, hmatch⟩ := h
  have hseg {κ : Cardinal.{0}} (hκ : κ < 𝔠) : ∃ a, #(Below r a) = κ := by
    have h1 : κ.ord < Ordinal.type r :=
      (ord_lt_ord.mpr hκ).trans_le (ord_le.mpr (by rw [Ordinal.card_type, hI]))
    obtain ⟨a, ha⟩ := Ordinal.typein_surj r h1
    exact ⟨a, (Ordinal.card_typein (r := r) a).symm.trans (by rw [ha, card_ord])⟩
  have htype : Ordinal.type r = (𝔠 : Cardinal.{0}).ord := by
    refine le_antisymm (not_lt.mp fun h ↦ ?_) (ord_le.mpr (by rw [Ordinal.card_type, hI]))
    obtain ⟨a, ha⟩ := Ordinal.typein_surj r h
    exact (hsmall a).ne ((Ordinal.card_typein (r := r) a).symm.trans (by rw [ha, card_ord]))
  refine ⟨⟨aleph0_le_continuum, ?_⟩, fun κ hκ ↦ ?_, ?_⟩
  · classical
    let _ : LinearOrder I := linearOrderOfSTO r
    have : WellFoundedLT I := ⟨fun a ↦ hr.wf.apply a⟩
    have hc : Order.cof I = (𝔠 : Cardinal.{0}).ord.cof := by
      rw [← htype]
      exact (Ordinal.cof_type I).symm
    rw [← hc, Order.le_cof_iff]
    intro S hS
    by_contra hlt
    obtain ⟨a, ha⟩ := hseg (not_le.mp hlt)
    obtain ⟨e⟩ := Cardinal.eq.mp ha
    obtain ⟨b, hb⟩ := hbd a fun x ↦ (e x).val
    obtain ⟨s, hs, hbs⟩ := hS b
    have h := hb (e.symm ⟨s, hs⟩)
    rw [e.apply_symm_apply] at h
    exact not_lt_of_ge hbs h
  · obtain ⟨a, rfl⟩ := hseg hκ
    obtain ⟨b, hb⟩ := hlim a
    exact (Order.succ_le_of_lt hb).trans_lt (hsmall b)
  · classical
    refine le_of_forall_lt fun κ hκ ↦ CardinalCharacteristics.HasCommonMatch.lt_meagreCoveringNumber
      fun J hJ f ↦ ?_
    obtain ⟨a, rfl⟩ := hseg hκ
    obtain ⟨e⟩ := hJ
    obtain ⟨g, hg⟩ := hmatch a fun x n ↦ if h : ∃ i, e i = x then f h.choose n else 0
    refine ⟨g, fun i ↦ ?_⟩
    obtain ⟨n, hn⟩ := hg (e i)
    have h : ∃ j, e j = e i := ⟨i, rfl⟩
    refine ⟨n, hn.trans ?_⟩
    rw [dite_eq_left h, e.injective h.choose_spec]

variable {L : Type} {l : ZFSet.{0}} (e : Coding L l)

private theorem card_pre {B : ZFSet.{0}} (hB : B ⊆ l) : ZFSet.card B = #(e.pre B) :=
  card_eq_of_mem_iff_image e.inj fun x ↦ ⟨fun hx ↦ by
    obtain ⟨y, rfl⟩ := e.onto x (hB hx)
    exact ⟨y, hx, rfl⟩, fun ⟨_, hy, h⟩ ↦ h ▸ hy⟩

include e in
private theorem card_coding : ZFSet.card l = #L :=
  (card_pre e fun _ h ↦ h).trans (by
    have : e.pre l = Set.univ := Set.eq_univ_of_forall e.mem
    rw [this, mk_univ])

private theorem card_reals : ZFSet.card (powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) = 𝔠 :=
  (card_coding Coding.reals).trans (by rw [mk_set, mk_nat, two_power_aleph0])

/-- Bounded functions, read in the universe. -/
private theorem bounded_iff (hl : l.IsTransitive) : BoundedIn Set.univ l ↔
    ∀ a, ∀ f : Below (fun x y ↦ e.enc x ∈ e.enc y) a → L, ∃ b, ∀ x, e.enc (f x) ∈ e.enc b := by
  constructor
  · intro h a f
    let F := ZFSet.range fun x ↦ ZFSet.pair (e.enc x.val) (e.enc (f x))
    have key {x : Below (fun x y ↦ e.enc x ∈ e.enc y) a} {z : ZFSet.{0}} :
        ZFSet.pair (e.enc x.val) z ∈ F ↔ z = e.enc (f x) := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨y, hy⟩
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hy
        rw [Subtype.ext (e.inj h1)]
      · rintro rfl
        exact ⟨x, rfl⟩
    obtain ⟨β, hβ, hb⟩ := h _ (e.mem a) F (Set.mem_univ _) ⟨fun p hp ↦ by
      obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨x.property, e.mem _⟩, fun x hx ↦ by
      obtain ⟨x, rfl⟩ := e.onto x (hl _ (e.mem a) hx)
      exact ⟨_, (key (x := ⟨x, hx⟩)).mpr rfl, fun _ h ↦ (key (x := ⟨x, hx⟩)).mp h⟩⟩
    obtain ⟨b, rfl⟩ := e.onto β hβ
    exact ⟨b, fun x ↦ hb _ x.property _ (e.mem _) (key.mpr rfl)⟩
  · intro h α hα f _ hf
    obtain ⟨a, rfl⟩ := e.onto α hα
    have hx (x : Below (fun x y ↦ e.enc x ∈ e.enc y) a) :
        ∃ y, ZFSet.pair (e.enc x.val) (e.enc y) ∈ f := by
      obtain ⟨z, hz, _⟩ := hf.2 _ x.property
      obtain ⟨y, rfl⟩ := e.onto z (ZFSet.pair_mem_prod.mp (hf.1 hz)).2
      exact ⟨y, hz⟩
    choose g hg using hx
    obtain ⟨b, hb⟩ := h a g
    refine ⟨_, e.mem b, fun ξ hξ η _ hp ↦ ?_⟩
    obtain ⟨x, rfl⟩ := e.onto ξ (hl _ (e.mem a) hξ)
    rw [(hf.2 _ hξ).unique hp (hg ⟨x, hξ⟩)]
    exact hb _

/-- Common matches, read in the universe. -/
private theorem match_iff (hl : l.IsTransitive) : MatchIn Set.univ l ↔
    ∀ a, ∀ F : Below (fun x y ↦ e.enc x ∈ e.enc y) a → ℕ → ℕ,
      ∃ g : ℕ → ℕ, ∀ x, ∃ n, g n = F x n := by
  constructor
  · intro h a F
    let T := ZFSet.range fun p : Below (fun x y ↦ e.enc x ∈ e.enc y) a × ℕ ↦
      ZFSet.pair (ZFSet.pair (e.enc p.1.val) (zfNat p.2)) (zfNat (F p.1 p.2))
    have key {x : Below (fun x y ↦ e.enc x ∈ e.enc y) a} {n : ℕ} {z : ZFSet.{0}} :
        ZFSet.pair (ZFSet.pair (e.enc x.val) (zfNat n)) z ∈ T ↔ z = zfNat (F x n) := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨⟨y, m⟩, hy⟩
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hy
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h1
        cases Subtype.ext (e.inj h1)
        cases zfNat_injective h2
        rfl
      · rintro rfl
        exact ⟨(x, n), rfl⟩
    obtain ⟨g, _, hg, hm⟩ := h _ (e.mem a) T (Set.mem_univ _) fun ξ hξ n hn ↦ by
      obtain ⟨x, rfl⟩ := e.onto ξ (hl _ (e.mem a) hξ)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, zfNat_mem_omega _, (key (x := ⟨x, hξ⟩)).mpr rfl,
        fun _ _ h ↦ (key (x := ⟨x, hξ⟩)).mp h⟩
    classical
    refine ⟨fun n ↦ if h : ∃ m, ZFSet.pair (zfNat n) (zfNat m) ∈ g then h.choose else 0,
      fun x ↦ ?_⟩
    obtain ⟨n, hn, m, hm, h1, h2⟩ := hm _ x.property
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := key.mp h1
    have hc : ∃ m, ZFSet.pair (zfNat n) (zfNat m) ∈ g := ⟨_, h2⟩
    refine ⟨n, ?_⟩
    change dite _ _ _ = _
    rw [dite_eq_left hc]
    exact zfNat_injective (hg _ hn _ (zfNat_mem_omega _) _ hm hc.choose_spec h2)
  · intro h α hα F _ hF
    obtain ⟨a, rfl⟩ := e.onto α hα
    have hx (x : Below (fun x y ↦ e.enc x ∈ e.enc y) a) (n : ℕ) :
        ∃ m, ZFSet.pair (ZFSet.pair (e.enc x.val) (zfNat n)) (zfNat m) ∈ F := by
      obtain ⟨m, hm, h, _⟩ := hF _ x.property _ (zfNat_mem_omega n)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, h⟩
    choose f hf using hx
    obtain ⟨g, hg⟩ := h a f
    have key {n : ℕ} {z : ZFSet.{0}} : ZFSet.pair (zfNat n) z ∈
        ZFSet.range (fun n ↦ ZFSet.pair (zfNat.{0} n) (zfNat (g n))) ↔ z = zfNat (g n) := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨m, hm⟩
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hm
        rw [zfNat_injective h1]
      · rintro rfl
        exact ⟨n, rfl⟩
    refine ⟨ZFSet.range fun n ↦ ZFSet.pair (zfNat.{0} n) (zfNat (g n)), Set.mem_univ _,
      fun n hn m _ m' _ h1 h2 ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact (key.mp h1).trans (key.mp h2).symm
    · obtain ⟨x, rfl⟩ := e.onto ξ (hl _ (e.mem a) hξ)
      obtain ⟨n, hn⟩ := hg ⟨x, hξ⟩
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega _, hf ⟨x, hξ⟩ n, key.mpr (by rw [hn])⟩

private theorem card_segment (hl : l.IsTransitive) (a : L) :
    ZFSet.card (e.enc a) = #(Below (fun x y ↦ e.enc x ∈ e.enc y) a) :=
  card_pre e (hl _ (e.mem a))

/-- The internal principle, read in the universe, is the ordinary one. -/
theorem faithful : HypothesisIn (Set.univ : Set ZFSet.{0}) ↔ RegularLimitContinuum := by
  constructor
  · rintro ⟨κ, _, hκ, h1, h2, h3, h4, h5, h6⟩
    let e := Coding.small κ
    have hl := hκ.isTransitive
    rw [hasInjectionIn_univ_iff, card_reals] at h1 h2
    have hc := h1.antisymm h2
    refine ⟨_, fun x y ↦ e.enc x ∈ e.enc y, ?_, (card_coding e).symm.trans hc, fun a ↦ ?_,
      fun a ↦ ?_, (bounded_iff e hl).mp h5, (match_iff e hl).mp h6⟩
    · have h1 : Std.Trichotomous fun x y ↦ e.enc x ∈ e.enc y := ⟨fun x y h h' ↦ by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκ.mem (e.mem x)) (hκ.mem (e.mem y))
          with h1 | h1 | h1
        · exact (h h1).elim
        · exact e.inj h1
        · exact (h' h1).elim⟩
      exact { wf := InvImage.wf e.enc ZFSet.mem_wf }
    · rw [← card_segment e hl, ← hc, ← not_le, ← hasInjectionIn_univ_iff]
      exact h3 _ (e.mem a)
    · obtain ⟨β, hβ, hb⟩ := h4 _ (e.mem a)
      obtain ⟨b, rfl⟩ := e.onto β hβ
      refine ⟨b, ?_⟩
      rwa [← card_segment e hl, ← card_segment e hl, ← not_le, ← hasInjectionIn_univ_iff]
  · rintro ⟨I, r, hr, hI, h3, h4, h5, h6⟩
    let e : Coding I (Ordinal.type r).toZFSet :=
      { enc x := (Ordinal.typein r x).toZFSet
        inj := Ordinal.toZFSet_injective.comp (Ordinal.typein_injective r)
        mem x := Ordinal.toZFSet_mem_toZFSet_iff.mpr (Ordinal.typein_lt_type r x)
        onto z hz := by
          obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hz
          obtain ⟨x, rfl⟩ := Ordinal.typein_surj r ho
          exact ⟨x, rfl⟩ }
    have he : (fun x y ↦ e.enc x ∈ e.enc y) = r := by
      ext x y
      exact Ordinal.toZFSet_mem_toZFSet_iff.trans (Ordinal.typein_lt_typein r)
    have hκ := ZFSet.isOrdinal_toZFSet (Ordinal.type r)
    have hl := hκ.isTransitive
    have hc := (card_coding e).trans hI
    have hb (s : I → I → Prop) (hs : (fun x y ↦ e.enc x ∈ e.enc y) = s) :
        BoundedIn Set.univ (Ordinal.type r).toZFSet ↔
          ∀ a, ∀ f : Below s a → I, ∃ b, ∀ x, s (f x) b := by
      subst hs
      exact bounded_iff e hl
    have hm (s : I → I → Prop) (hs : (fun x y ↦ e.enc x ∈ e.enc y) = s) :
        MatchIn Set.univ (Ordinal.type r).toZFSet ↔
          ∀ a, ∀ F : Below s a → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ x, ∃ n, g n = F x n := by
      subst hs
      exact match_iff e hl
    have hs := card_segment e hl
    simp only [he] at hs
    refine ⟨_, Set.mem_univ _, hκ, ?_, ?_, fun α hα ↦ ?_, fun α hα ↦ ?_, (hb r he).mpr h5,
      (hm r he).mpr h6⟩
    · rw [hasInjectionIn_univ_iff, card_reals, hc]
    · rw [hasInjectionIn_univ_iff, card_reals, hc]
    · obtain ⟨a, rfl⟩ := e.onto α hα
      rw [hasInjectionIn_univ_iff, hc, hs, not_le]
      exact h3 a
    · obtain ⟨a, rfl⟩ := e.onto α hα
      obtain ⟨b, h⟩ := h4 a
      refine ⟨_, e.mem b, ?_⟩
      rwa [hasInjectionIn_univ_iff, hs, hs, not_le]

end TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum
