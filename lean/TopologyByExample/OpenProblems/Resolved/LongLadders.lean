/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Order.Prod.Lex.Basic
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Spaces.RudinPart03

/-!
# Coherent ladders of countable length

A ladder of length `ω · i` is a strictly increasing function on the pairs `(j, n)` with `j < i`,
ordered lexicographically, with values in the countable ordinals. From the diamond principle we
construct countable sets `B i δ` of ladders of length `ω · i` with supremum `δ` which are closed
under restriction to the lengths `ω · j`, and one ladder `z i δ` for each `i` and `δ`, such that for
every closed unbounded set `C` and every `i` some `z i δ` is in `B i δ` and has all its values
in `C`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.LongLadders

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The countable ordinals have a least element. -/
noncomputable local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁

/-- The first pair of the block `i`. -/
@[expose] def bl (i : Ω₁) : Ω₁ ×ₗ ℕ := toLex (i, 0)

theorem lt_bl {x : Ω₁ ×ₗ ℕ} {i : Ω₁} : x < bl i ↔ (ofLex x).1 < i := by
  rw [Prod.Lex.lt_iff]
  exact ⟨fun h ↦ h.elim id fun h ↦ (Nat.not_lt_zero _ h.2).elim, Or.inl⟩

theorem bl_strictMono : StrictMono bl := fun _ _ h ↦ lt_bl.2 h

/-- The restriction of a ladder to length `ω · i`. -/
@[expose] noncomputable def res (i : Ω₁) (f : Ω₁ ×ₗ ℕ → Ω₁) (x : Ω₁ ×ₗ ℕ) : Ω₁ :=
  open Classical in if x < bl i then f x else ⊥

theorem res_of_lt {i : Ω₁} {f : Ω₁ ×ₗ ℕ → Ω₁} {x : Ω₁ ×ₗ ℕ} (h : x < bl i) : res i f x = f x :=
  ite_eq_left h

theorem res_of_le {i : Ω₁} {f : Ω₁ ×ₗ ℕ → Ω₁} {x : Ω₁ ×ₗ ℕ} (h : bl i ≤ x) : res i f x = ⊥ :=
  ite_eq_right h.not_gt

theorem res_congr {i : Ω₁} {f g : Ω₁ ×ₗ ℕ → Ω₁} (h : ∀ x < bl i, f x = g x) :
    res i f = res i g := by
  funext x
  rcases lt_or_ge x (bl i) with hx | hx
  · rw [res_of_lt hx, res_of_lt hx, h x hx]
  · rw [res_of_le hx, res_of_le hx]

/-- Coherent ladders which guess closed unbounded sets. -/
structure Ladders where
  /-- The ladders of length `ω · i` with supremum `δ`. -/
  B : Ω₁ → Ω₁ → Set (Ω₁ ×ₗ ℕ → Ω₁)
  /-- The guessing ladders. -/
  z : Ω₁ → Ω₁ → Ω₁ ×ₗ ℕ → Ω₁
  countable : ∀ i δ, (B i δ).Countable
  strictMonoOn : ∀ {i δ f}, f ∈ B i δ → StrictMonoOn f (Iio (bl i))
  lt : ∀ {i δ f}, f ∈ B i δ → ∀ x < bl i, f x < δ
  cofinal : ∀ {i δ f}, f ∈ B i δ → ∀ β < δ, ∃ x < bl i, β < f x
  res_mem : ∀ {i δ f}, f ∈ B i δ → ∀ j < i, ∃ γ < f (bl j), res j f ∈ B j γ
  guess : ∀ (C : Set Ω₁), IsClub C → ∀ i, ∃ δ, z i δ ∈ B i δ ∧ ∀ x < bl i, z i δ x ∈ C

section Construction

variable (d : OrdinalCombinatorics.DiamondSequence)

/-- The function `f` extends the ladder `b` of length `ω · j` to a ladder of length `ω · i` with
supremum `δ` and new values in `S`. -/
private def Ext (i : Ω₁) (B : ∀ j, j < i → Ω₁ → Set (Ω₁ ×ₗ ℕ → Ω₁)) (S : Set Ω₁) (δ j γ : Ω₁)
    (b f : Ω₁ ×ₗ ℕ → Ω₁) : Prop :=
  (StrictMonoOn f (Iio (bl i)) ∧ (∀ x < bl i, f x < δ) ∧ (∀ β < δ, ∃ x < bl i, β < f x) ∧
    (∀ j h, ∃ γ < f (bl j), res j f ∈ B j h γ) ∧ res i f = f) ∧
  res j f = b ∧ γ < f (bl j) ∧ ∀ x < bl i, bl j ≤ x → f x ∈ S

/-- The ladders of length `ω · i`, computed from the shorter ones. -/
private def step (i : Ω₁) (B : ∀ j, j < i → Ω₁ → Set (Ω₁ ×ₗ ℕ → Ω₁)) (δ : Ω₁) :
    Set (Ω₁ ×ₗ ℕ → Ω₁) :=
  {f | (i = ⊥ ∧ δ = ⊥ ∧ f = fun _ ↦ ⊥) ∨ ∃ (j : Ω₁) (h : j < i) (γ : Ω₁), γ < δ ∧ ∃ b ∈ B j h γ,
    ∃ hex : ∃ f, Ext i B (d.guess δ) δ j γ b f, f = hex.choose}

private noncomputable def fam : Ω₁ → Ω₁ → Set (Ω₁ ×ₗ ℕ → Ω₁) := WellFoundedLT.fix (step d)

private theorem fam_eq (i : Ω₁) : fam d i = step d i fun j _ ↦ fam d j :=
  WellFoundedLT.fix_eq _ _

private theorem fam_bot : (fun _ ↦ ⊥) ∈ fam d ⊥ ⊥ := by
  rw [fam_eq]
  exact Or.inl ⟨rfl, rfl, rfl⟩

private theorem fam_countable (i δ : Ω₁) : (fam d i δ).Countable := by
  classical
  induction i using WellFoundedLT.induction generalizing δ with
  | ind i ih =>
    let ch (j γ : Ω₁) (b : Ω₁ ×ₗ ℕ → Ω₁) : Ω₁ ×ₗ ℕ → Ω₁ :=
      if h : ∃ f, Ext i (fun j _ ↦ fam d j) (d.guess δ) δ j γ b f then h.choose else fun _ ↦ ⊥
    have h1 : (insert (fun _ ↦ ⊥) (⋃ j ∈ Iio i, ⋃ γ ∈ Iio δ, ch j γ '' fam d j γ)).Countable :=
      ((to_countable (Iio i)).biUnion fun j hj ↦ (to_countable (Iio δ)).biUnion fun γ _ ↦
        (ih j hj γ).image _).insert _
    refine h1.mono fun f hf ↦ ?_
    rw [fam_eq] at hf
    rcases hf with ⟨-, -, hf⟩ | ⟨j, hj, γ, hγ, b, hb, hex, rfl⟩
    · exact Or.inl hf
    · refine Or.inr (mem_biUnion (mem_Iio.2 hj) (mem_biUnion (mem_Iio.2 hγ) ⟨b, hb, ?_⟩))
      exact dite_eq_left hex

private theorem fam_prop {i δ : Ω₁} {f : Ω₁ ×ₗ ℕ → Ω₁} (hf : f ∈ fam d i δ) :
    StrictMonoOn f (Iio (bl i)) ∧ (∀ x < bl i, f x < δ) ∧ (∀ β < δ, ∃ x < bl i, β < f x) ∧
      (∀ j < i, ∃ γ < f (bl j), res j f ∈ fam d j γ) ∧ res i f = f := by
  rw [fam_eq] at hf
  rcases hf with ⟨rfl, rfl, rfl⟩ | ⟨j, hj, γ, hγ, b, hb, hex, rfl⟩
  · have h1 (x : Ω₁ ×ₗ ℕ) : ¬ x < bl ⊥ := fun h ↦ not_lt_bot (lt_bl.1 h)
    refine ⟨fun x hx ↦ (h1 x hx).elim, fun x hx ↦ (h1 x hx).elim, fun β hβ ↦ (not_lt_bot hβ).elim,
      fun j hj ↦ (not_lt_bot hj).elim, funext fun x ↦ res_of_le (not_lt.1 (h1 x))⟩
  · exact hex.choose_spec.1

private theorem exists_bound {ι : Type} [Countable ι] (f : ι → Ω₁) : ∃ b, ∀ i, f i < b := by
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range f)
  exact ⟨b, fun i ↦ hb (mem_range_self i)⟩

private theorem isClub_closed (φ : Ω₁ → Ω₁) : IsClub {δ : Ω₁ | ∀ t < δ, φ t < δ} := by
  refine IsClub.diag ?_ fun t ↦ isClub_Ioi (φ t)
  rw [RudinDowker.cof_index 0]
  simp

/-- An increasing sequence in `C` with supremum `δ`. -/
private theorem exists_seq {C : Set Ω₁} {φ : Ω₁ → Ω₁} (hφ : ∀ t, φ t ∈ C ∧ t < φ t) {γ δ : Ω₁}
    (hδ : ∀ t < δ, φ t < δ) (hγ : γ < δ) : ∃ a : ℕ → Ω₁, StrictMono a ∧ (∀ n, a n ∈ C) ∧ γ < a 0 ∧
      (∀ n, a n < δ) ∧ ∀ β < δ, ∃ n, β < a n := by
  obtain ⟨t, ht⟩ := (to_countable (Iio δ)).exists_eq_range ⟨γ, hγ⟩
  have ht' (n) : t n < δ := ht.ge (mem_range_self n)
  let a : ℕ → Ω₁ := fun n ↦ Nat.rec (φ γ) (fun n x ↦ φ (max x (t n))) n
  have ha (n) : a (n + 1) = φ (max (a n) (t n)) := rfl
  have hlt (n) : a n < δ := by
    induction n with
    | zero => exact hδ γ hγ
    | succ n ih => exact hδ _ (max_lt ih (ht' n))
  refine ⟨a, strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hφ _).2, fun n ↦ ?_,
    (hφ γ).2, hlt, fun β hβ ↦ ?_⟩
  · cases n with
    | zero => exact (hφ γ).1
    | succ n => exact (hφ _).1
  · obtain ⟨n, rfl⟩ := ht.le hβ
    exact ⟨n + 1, (le_max_right _ _).trans_lt (hφ _).2⟩

/-- It suffices to extend a ladder for all `δ` in a closed unbounded set. -/
private theorem exists_of_club {C K : Set Ω₁} (hK : IsClub K) {i j γ : Ω₁} (hj : j < i)
    {b : Ω₁ ×ₗ ℕ → Ω₁} (hb : b ∈ fam d j γ)
    (h : ∀ δ ∈ K, γ < δ → ∃ f, Ext i (fun j _ ↦ fam d j) C δ j γ b f) (η : Ω₁) :
    ∃ δ, η < δ ∧ γ < δ ∧ ∃ hex : ∃ f, Ext i (fun j _ ↦ fam d j) (d.guess δ) δ j γ b f,
      hex.choose ∈ fam d i δ ∧ ∀ x < bl i, bl j ≤ x → hex.choose x ∈ C := by
  have hcf : cof Ω₁ ≠ Cardinal.aleph0 := by
    rw [RudinDowker.cof_index 0]
    simp
  obtain ⟨δ, hδ, hδK, hδη⟩ := d.stationary C (hK.inter hcf (isClub_Ioi (max η γ)))
  have hδη := max_lt_iff.1 (mem_Ioi.1 hδη)
  have hex : ∃ f, Ext i (fun j _ ↦ fam d j) (d.guess δ) δ j γ b f := by
    obtain ⟨f, h1, h2, h3, h4⟩ := h δ hδK hδη.2
    refine ⟨f, h1, h2, h3, fun x hx hjx ↦ ?_⟩
    rw [show d.guess δ = C ∩ Iio δ from hδ]
    exact ⟨h4 x hx hjx, h1.2.1 x hx⟩
  refine ⟨δ, hδη.1, hδη.2, hex, ?_, fun x hx hjx ↦ ?_⟩
  · rw [fam_eq]
    exact Or.inr ⟨j, hj, γ, hδη.2, b, hb, hex, rfl⟩
  · have h5 := hex.choose_spec.2.2.2 x hx hjx
    exact ((show d.guess δ = C ∩ Iio δ from hδ).le h5).1

/-- The successor case: one more block. -/
private theorem ext_succ {C : Set Ω₁} {φ : Ω₁ → Ω₁} (hφ : ∀ t, φ t ∈ C ∧ t < φ t) {i l j : Ω₁}
    (hl : l < i) (hli : ∀ x < i, x ≤ l) (hjl : j ≤ l) {γ γ' δ : Ω₁} {b b' : Ω₁ ×ₗ ℕ → Ω₁}
    (hb' : b' ∈ fam d l γ') (hbb' : res j b' = b) (hγ : j < l → γ < b' (bl j))
    (hγγ' : j = l → γ = γ')
    (hC : ∀ x < bl l, bl j ≤ x → b' x ∈ C) (hδ : ∀ t < δ, φ t < δ) (hγδ : γ' < δ) :
    ∃ f, Ext i (fun j _ ↦ fam d j) C δ j γ b f := by
  classical
  obtain ⟨a, ha, haC, ha0, haδ, hac⟩ := exists_seq hφ hδ hγδ
  obtain ⟨h1, h2, h3, h4, h5⟩ := fam_prop d hb'
  let f (x : Ω₁ ×ₗ ℕ) : Ω₁ := if x < bl l then b' x else if x < bl i then a (ofLex x).2 else ⊥
  have hf1 {x} (hx : x < bl l) : f x = b' x := ite_eq_left hx
  have hf2 {x} (hx : bl l ≤ x) (hxi : x < bl i) : f x = a (ofLex x).2 :=
    (ite_eq_right hx.not_gt).trans (ite_eq_left hxi)
  have hli' : bl l < bl i := bl_strictMono hl
  have hfst {x} (hx : bl l ≤ x) (hxi : x < bl i) : (ofLex x).1 = l :=
    le_antisymm (hli _ (lt_bl.1 hxi)) (not_lt.1 fun h ↦ hx.not_gt (lt_bl.2 h))
  have hres {j'} (hj' : j' ≤ l) : res j' f = res j' b' := res_congr fun x hx ↦
    hf1 (hx.trans_le (bl_strictMono.monotone hj'))
  have hfl : f (bl l) = a 0 := hf2 le_rfl hli'
  refine ⟨f, ⟨fun x hx y hy hxy ↦ ?_, fun x hx ↦ ?_, fun β hβ ↦ ?_, fun j' hj' ↦ ?_,
    funext fun x ↦ ?_⟩, (hres hjl).trans hbb', ?_, fun x hx hjx ↦ ?_⟩
  · rcases lt_or_ge y (bl l) with hyl | hyl
    · rw [hf1 hyl, hf1 (hxy.trans hyl)]
      exact h1 (hxy.trans hyl) hyl hxy
    · rw [hf2 hyl hy]
      rcases lt_or_ge x (bl l) with hxl | hxl
      · rw [hf1 hxl]
        exact (h2 x hxl).trans (ha0.trans_le (ha.monotone (Nat.zero_le _)))
      · rw [hf2 hxl hx]
        refine ha ?_
        rcases Prod.Lex.lt_iff.1 hxy with h | h
        · rw [hfst hxl hx, hfst hyl hy] at h
          exact (lt_irrefl _ h).elim
        · exact h.2
  · rcases lt_or_ge x (bl l) with hxl | hxl
    · rw [hf1 hxl]
      exact (h2 x hxl).trans hγδ
    · rw [hf2 hxl hx]
      exact haδ _
  · obtain ⟨n, hn⟩ := hac β hβ
    have hx : (toLex (l, n) : Ω₁ ×ₗ ℕ) < bl i := lt_bl.2 hl
    refine ⟨toLex (l, n), hx, ?_⟩
    rw [hf2 (not_lt.1 fun h ↦ lt_irrefl _ (lt_bl.1 h)) hx]
    exact hn
  · rcases (hli j' hj').lt_or_eq with h | rfl
    · obtain ⟨γ₁, hγ₁, hm⟩ := h4 j' h
      refine ⟨γ₁, ?_, ?_⟩
      · rwa [hf1 (bl_strictMono h)]
      · rwa [hres h.le]
    · refine ⟨γ', by rwa [hfl], ?_⟩
      rwa [hres le_rfl, h5]
  · rcases lt_or_ge x (bl i) with h | h
    · exact res_of_lt h
    · rw [res_of_le h]
      exact ((ite_eq_right (hli'.trans_le h).not_gt).trans (ite_eq_right h.not_gt)).symm
  · rcases hjl.lt_or_eq with h | rfl
    · rw [hf1 (bl_strictMono h)]
      exact hγ h
    · rw [hfl, hγγ' rfl]
      exact ha0
  · rcases lt_or_ge x (bl l) with hxl | hxl
    · rw [hf1 hxl]
      exact hC x hxl hjx
    · rw [hf2 hxl hx]
      exact haC _

/-- The limit case: the union of a chain of ladders. -/
private theorem ext_limit {C : Set Ω₁} {i j : Ω₁} (k : ℕ → Ω₁) (hk : StrictMono k) (hk0 : k 0 = j)
    (hki : ∀ n, k n < i) (hkc : ∀ β < i, ∃ n, β < k n) {γ δ : Ω₁} {b : Ω₁ ×ₗ ℕ → Ω₁}
    (hb : b ∈ fam d j γ) (hγδ : γ < δ)
    (h : ∀ n, ∀ γ' < δ, ∀ b' ∈ fam d (k n) γ', ∀ η < δ, ∃ δ', η < δ' ∧ δ' < δ ∧
      ∃ f ∈ fam d (k (n + 1)) δ', res (k n) f = b' ∧ γ' < f (bl (k n)) ∧
        ∀ x < bl (k (n + 1)), bl (k n) ≤ x → f x ∈ C) :
    ∃ f, Ext i (fun j _ ↦ fam d j) C δ j γ b f := by
  classical
  obtain ⟨t, ht⟩ := (to_countable (Iio δ)).exists_eq_range ⟨γ, hγδ⟩
  have ht' (n) : t n < δ := ht.ge (mem_range_self n)
  let St (n : ℕ) : Type := {s : Ω₁ × (Ω₁ ×ₗ ℕ → Ω₁) // s.2 ∈ fam d (k n) s.1 ∧ s.1 < δ}
  have hnext (n) (s : St n) : ∃ s' : St (n + 1), t n < s'.val.1 ∧ res (k n) s'.val.2 = s.val.2 ∧
      s.val.1 < s'.val.2 (bl (k n)) ∧
        ∀ x < bl (k (n + 1)), bl (k n) ≤ x → s'.val.2 x ∈ C := by
    obtain ⟨δ', h1, h2, f, hf, h3⟩ := h n s.val.1 s.property.2 s.val.2 s.property.1 (t n) (ht' n)
    exact ⟨⟨(δ', f), hf, h2⟩, h1, h3⟩
  choose nx hnx using hnext
  let s : ∀ n, St n := fun n ↦ Nat.rec ⟨(γ, b), hk0.symm ▸ hb, hγδ⟩ nx n
  have hs (n) : s (n + 1) = nx n (s n) := rfl
  let g (n : ℕ) : Ω₁ ×ₗ ℕ → Ω₁ := (s n).val.2
  have hg0 : g 0 = b := rfl
  have hgm (n) : g n ∈ fam d (k n) (s n).val.1 := (s n).property.1
  have hgs (n x) (hx : x < bl (k n)) : g (n + 1) x = g n x := by
    have h1 : res (k n) (g (n + 1)) = g n := (hnx n (s n)).2.1
    rw [← h1, res_of_lt hx]
  have hbk {m n} (hmn : m ≤ n) : bl (k m) ≤ bl (k n) :=
    bl_strictMono.monotone (hk.monotone hmn)
  have hco {m n x} (hmn : m ≤ n) (hx : x < bl (k m)) : g n x = g m x := by
    induction n, hmn using Nat.le_induction with
    | base => rfl
    | succ n hmn ih => rw [hgs n x (hx.trans_le (hbk hmn)), ih]
  have hex {x} (hx : x < bl i) : ∃ n, x < bl (k n) :=
    (hkc _ (lt_bl.1 hx)).imp fun n hn ↦ lt_bl.2 hn
  let f (x : Ω₁ ×ₗ ℕ) : Ω₁ := if hx : ∃ n, x < bl (k n) then g (Nat.find hx) x else ⊥
  have hf {n x} (hx : x < bl (k n)) : f x = g n x := by
    have h1 : ∃ n, x < bl (k n) := ⟨n, hx⟩
    exact (dite_eq_left h1).trans (hco (Nat.find_min' h1 hx) (Nat.find_spec h1)).symm
  have hres {j' n} (hj' : j' ≤ k n) : res j' f = res j' (g n) := res_congr fun x hx ↦
    hf (hx.trans_le (bl_strictMono.monotone hj'))
  refine ⟨f, ⟨fun x hx y hy hxy ↦ ?_, fun x hx ↦ ?_, fun β hβ ↦ ?_, fun j' hj' ↦ ?_,
    funext fun x ↦ ?_⟩, ?_, ?_, fun x hx hjx ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hex hy
    rw [hf hn, hf (hxy.trans hn)]
    exact (fam_prop d (hgm n)).1 (hxy.trans hn) hn hxy
  · obtain ⟨n, hn⟩ := hex hx
    rw [hf hn]
    exact ((fam_prop d (hgm n)).2.1 x hn).trans (s n).property.2
  · obtain ⟨n, rfl⟩ := ht.le hβ
    obtain ⟨x, hx, h1⟩ := (fam_prop d (hgm (n + 1))).2.2.1 (t n) (hnx n (s n)).1
    refine ⟨x, hx.trans (bl_strictMono (hki _)), ?_⟩
    rwa [hf hx]
  · obtain ⟨n, hn⟩ := hkc j' hj'
    obtain ⟨γ₁, hγ₁, hm⟩ := (fam_prop d (hgm n)).2.2.2.1 j' hn
    refine ⟨γ₁, ?_, ?_⟩
    · rwa [hf (bl_strictMono hn)]
    · rwa [hres hn.le]
  · rcases lt_or_ge x (bl i) with h1 | h1
    · exact res_of_lt h1
    · rw [res_of_le h1]
      have h2 : ¬ ∃ n, x < bl (k n) := by
        rintro ⟨n, hn⟩
        exact h1.not_gt (hn.trans (bl_strictMono (hki n)))
      exact Eq.symm (dite_eq_right h2)
  · rw [hres (n := 0) hk0.ge, hg0]
    exact (fam_prop d hb).2.2.2.2
  · have h1 : bl j < bl (k 1) := bl_strictMono (hk0 ▸ hk Nat.zero_lt_one)
    rw [hf h1, ← hk0]
    exact (hnx 0 (s 0)).2.2.1
  · have h1 := hex hx
    obtain ⟨n, hn⟩ : ∃ n, Nat.find h1 = n + 1 := Nat.exists_eq_succ_of_ne_zero fun h2 ↦ by
      have h3 := Nat.find_spec h1
      rw [h2, hk0] at h3
      exact hjx.not_gt h3
    have h2 := Nat.find_spec h1
    rw [hn] at h2
    rw [hf h2]
    exact (hnx n (s n)).2.2.2 x h2 (not_lt.1 (Nat.find_min h1 (by omega)))

private theorem unbounded {C : Set Ω₁} (hC : IsClub C) (i : Ω₁) : ∀ j < i, ∀ γ, ∀ b ∈ fam d j γ,
    ∀ η, ∃ δ, η < δ ∧ γ < δ ∧ ∃ hex : ∃ f, Ext i (fun j _ ↦ fam d j) (d.guess δ) δ j γ b f,
      hex.choose ∈ fam d i δ ∧ ∀ x < bl i, bl j ≤ x → hex.choose x ∈ C := by
  classical
  have hφ (t : Ω₁) : ∃ c, c ∈ C ∧ t < c := by
    obtain ⟨t', ht'⟩ := exists_gt t
    obtain ⟨c, hc, h⟩ := hC.isCofinal t'
    exact ⟨c, hc, ht'.trans_le h⟩
  choose φ hφ using hφ
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro j hj γ b hb
    by_cases hl : ∃ l < i, ∀ x < i, x ≤ l
    · obtain ⟨l, hl, hli⟩ := hl
      obtain ⟨γ', b', hb', h1, h2, h3, h4⟩ : ∃ γ', ∃ b' ∈ fam d l γ', res j b' = b ∧
          (j < l → γ < b' (bl j)) ∧ (j = l → γ = γ') ∧ ∀ x < bl l, bl j ≤ x → b' x ∈ C := by
        rcases (hli j hj).lt_or_eq with h | rfl
        · obtain ⟨δ, -, -, hex, h1, h2⟩ := ih l hl j h γ b hb ⊥
          exact ⟨δ, _, h1, hex.choose_spec.2.1, fun _ ↦ hex.choose_spec.2.2.1,
            fun h' ↦ (h.ne h').elim, h2⟩
        · exact ⟨γ, b, hb, (fam_prop d hb).2.2.2.2, fun h ↦ (lt_irrefl _ h).elim, fun _ ↦ rfl,
            fun x hx hjx ↦ (hjx.not_gt hx).elim⟩
      have hK := (isClub_closed φ).inter_Ioi γ'
      exact exists_of_club d hK hj hb fun δ hδ _ ↦
        ext_succ d hφ hl hli (hli j hj) hb' h1 h2 h3 h4 hδ.1 hδ.2
    · push Not at hl
      have hψ (t : Ω₁) : ∃ c, t < c ∧ (t < i → c < i) := by
        by_cases ht : t < i
        · obtain ⟨c, hc, h⟩ := hl t ht
          exact ⟨c, h, fun _ ↦ hc⟩
        · obtain ⟨c, hc⟩ := exists_gt t
          exact ⟨c, hc, fun h ↦ (ht h).elim⟩
      choose ψ hψ using hψ
      obtain ⟨a, ha, -, ha0, hai, hac⟩ := exists_seq (C := univ) (φ := ψ)
        (fun t ↦ ⟨mem_univ _, (hψ t).1⟩) (fun t ht ↦ (hψ t).2 ht) hj
      let k (n : ℕ) : Ω₁ := n.casesOn j a
      have hk : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ by
        cases n with
        | zero => exact ha0
        | succ n => exact ha n.lt_succ_self
      have hki (n) : k n < i := by
        cases n with
        | zero => exact hj
        | succ n => exact hai n
      have hw (n γ' b' η) : ∃ δ', b' ∈ fam d (k n) γ' → η < δ' ∧
          ∃ f ∈ fam d (k (n + 1)) δ', res (k n) f = b' ∧ γ' < f (bl (k n)) ∧
            ∀ x < bl (k (n + 1)), bl (k n) ≤ x → f x ∈ C := by
        by_cases hb' : b' ∈ fam d (k n) γ'
        · obtain ⟨δ', h1, -, hex, h2, h3⟩ :=
            ih (k (n + 1)) (hki (n + 1)) (k n) (hk n.lt_succ_self) γ' b' hb' η
          exact ⟨δ', fun _ ↦ ⟨h1, _, h2, hex.choose_spec.2.1, hex.choose_spec.2.2.1, h3⟩⟩
        · exact ⟨⊥, fun h ↦ (hb' h).elim⟩
      choose w hw using hw
      have hH (t : Ω₁) : ∃ c, ∀ n, ∀ γ' ≤ t, ∀ b' ∈ fam d (k n) γ', ∀ η ≤ t, w n γ' b' η < c := by
        have hIic : (Iic t).Countable := by
          obtain ⟨t', ht'⟩ := exists_gt t
          exact (to_countable (Iio t')).mono fun x hx ↦ (mem_Iic.1 hx).trans_lt ht'
        have h1 : (⋃ n, ⋃ γ' ∈ Iic t, ⋃ b' ∈ fam d (k n) γ', w n γ' b' '' Iic t).Countable :=
          countable_iUnion fun n ↦ hIic.biUnion fun γ' _ ↦
            (fam_countable d (k n) γ').biUnion fun b' _ ↦ hIic.image _
        obtain ⟨c, hc⟩ := OrdinalCombinatorics.exists_bound_of_countable h1
        exact ⟨c, fun n γ' hγ' b' hb' η hη ↦ hc (mem_iUnion.2 ⟨n, mem_biUnion (mem_Iic.2 hγ')
          (mem_biUnion hb' ⟨η, hη, rfl⟩)⟩)⟩
      choose Hb hHb using hH
      refine exists_of_club d (isClub_closed Hb) hj hb fun δ hδ hγδ ↦ ?_
      refine ext_limit d k hk rfl hki (fun β hβ ↦ ?_) hb hγδ fun n γ' hγ' b' hb' η hη ↦ ?_
      · obtain ⟨n, hn⟩ := hac β hβ
        exact ⟨n + 1, hn⟩
      · obtain ⟨h1, h2⟩ := hw n γ' b' η hb'
        refine ⟨_, h1, ?_, h2⟩
        exact (hHb (max γ' η) n γ' (le_max_left _ _) b' hb' η (le_max_right _ _)).trans
          (hδ _ (max_lt hγ' hη))

end Construction

/-- The diamond principle gives coherent ladders which guess closed unbounded sets. -/
theorem nonempty_ladders (h : OrdinalCombinatorics.Diamond) : Nonempty Ladders := by
  classical
  obtain ⟨d⟩ := h
  let z (i δ : Ω₁) : Ω₁ ×ₗ ℕ → Ω₁ :=
    if h : ∃ f, Ext i (fun j _ ↦ fam d j) (d.guess δ) δ ⊥ ⊥ (fun _ ↦ ⊥) f then h.choose
      else fun _ ↦ ⊥
  let z' (i δ : Ω₁) : Ω₁ ×ₗ ℕ → Ω₁ := if i = ⊥ then fun _ ↦ ⊥ else z i δ
  refine ⟨⟨fam d, z', fam_countable d, fun h ↦ (fam_prop d h).1, fun h ↦ (fam_prop d h).2.1,
    fun h ↦ (fam_prop d h).2.2.1, fun h ↦ (fam_prop d h).2.2.2.1, fun C hC i ↦ ?_⟩⟩
  rcases eq_or_ne i ⊥ with rfl | hi
  · refine ⟨⊥, ?_, fun x hx ↦ (not_lt_bot (lt_bl.1 hx)).elim⟩
    have h1 : z' ⊥ ⊥ = fun _ ↦ ⊥ := ite_eq_left rfl
    rw [h1]
    exact fam_bot d
  · obtain ⟨δ, -, -, hex, h1, h2⟩ :=
      unbounded d hC i ⊥ (bot_lt_iff_ne_bot.2 hi) ⊥ _ (fam_bot d) ⊥
    have h3 : z' i δ = hex.choose := (ite_eq_right hi).trans (dite_eq_left hex)
    refine ⟨δ, ?_, fun x hx ↦ ?_⟩
    · rwa [h3]
    · rw [h3]
      exact h2 x hx (not_lt.1 fun h ↦ not_lt_bot (lt_bl.1 h))

end TopologyByExample.OpenProblems.Resolved.LongLadders
