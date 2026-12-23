/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomBorel.RandomOpen
import TopologyByExample.Forcing.FiniteNorm.Decide
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomBorel.RandomTable
import all TopologyByExample.Forcing.RandomBorel.RandomOpen

/-!
# Codes for the types of names

Let `e_ξ`, `ξ < ω₁`, enumerate countable sets of coins in the ground model. For `a < ω₁` the coins
of the `e_ζ` with `ζ < a` are numbered. The code of a name consists of a finite table and of the
numbers of finitely many of its coins, where the coins without a number are only marked. The codes
are natural numbers, and they are definable in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel FilterMiller CccPrecaliber

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E p₀ ee a ξ η : ZFSet.{u}} {ev : ZFSet.{u} → ZFSet.{u} → ℕ} {n k m d : ℕ}

private theorem definable3_apply {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable3 N (fun y f x : ZFSet.{u} ↦ y = apply f x) := by
  have h : DefinablePred N (fun ρ ↦ ∀ z ∈ N, z ∈ ρ 0 ↔ ∃ y ∈ N, ZFSet.pair (ρ 2) y ∈ ρ 1 ∧
      z ∈ y) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  have ha (z : ZFSet.{u}) : z ∈ apply (ρ 1) (ρ 2) ↔ ∃ y ∈ N, ZFSet.pair (ρ 2) y ∈ ρ 1 ∧ z ∈ y := by
    rw [apply, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hz⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hy
      exact ⟨y, trans (ran_mem (hρ 1)) h1, h2, hz⟩
    · rintro ⟨y, -, h, hz⟩
      exact ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, h⟩, h⟩, hz⟩
  constructor
  · intro h
    ext z
    rw [ha]
    refine ⟨fun hz ↦ (h z (trans (hρ 0) hz)).mp hz, fun hz ↦ ?_⟩
    obtain ⟨y, hy, h1, hzy⟩ := hz
    exact (h z (trans hy hzy)).mpr ⟨y, hy, h1, hzy⟩
  · intro h z _
    rw [show ρ 0 = _ from h, ha]

/-- Values of definable functions at definable arguments are definable. -/
theorem defTerm_apply {N : Set ZFSet.{u}} [TransitiveModel N]
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) (hs : DefTerm N s) :
    DefTerm N (fun ρ ↦ apply (t ρ) (s ρ)) :=
  .app2 definable3_apply (fun _ ha _ hb ↦ apply_mem ha hb) ht hs

theorem defTerm_coin {N : Set ZFSet.{u}} [TransitiveModel N]
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm N t)
    (hb : FilterMiller.Term N b) : DefTerm N (fun ρ ↦ coin (t ρ) (b ρ)) :=
  defTerm_apply ht (.en hb)

/-- The coin `y` belongs to one of the enumerations with an index in `a`. -/
@[expose] def Old (ee a y : ZFSet.{u}) : Prop := ∃ ζ ∈ a, ∃ l : ℕ, coin (apply ee ζ) l = y

/-- The number of the coin `y` among the coins with an index in `a`, and zero if there is none. -/
noncomputable def mark (ev : ZFSet.{u} → ZFSet.{u} → ℕ) (ee a y : ZFSet.{u}) : ℕ :=
  sInf {c | ∃ ζ ∈ a, ∃ l : ℕ, c = Nat.pair (ev a ζ) l + 1 ∧ coin (apply ee ζ) l = y}

/-- The code of the first finite table for the name with the index `ξ` which is correct at `k` up
to `2⁻ⁿ`. -/
noncomputable def tableCode (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (E p₀ ee ξ : ZFSet.{u})
    (n k : ℕ) : ℕ :=
  sInf {c | ∃ m d, c = Nat.pair m d ∧ IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d}

/-- The marks of the first `m` coins of the name with the index `ξ`. -/
noncomputable def marks (ev : ZFSet.{u} → ZFSet.{u} → ℕ) (ee a ξ : ZFSet.{u}) (m : ℕ) : Finset ℕ :=
  (Finset.range m).image fun i ↦ Nat.pair i (mark ev ee a (coin (apply ee ξ) i))

/-- The code of the type of the name with the index `ξ`, relative to `a`. -/
noncomputable def typeCode (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (ev : ZFSet.{u} → ZFSet.{u} → ℕ) (E p₀ ee a ξ : ZFSet.{u}) (n k : ℕ) : ℕ :=
  Nat.pair (tableCode hκ hω E p₀ ee ξ n k)
    (code (marks ev ee a ξ (tableCode hκ hω E p₀ ee ξ n k).unpair.1))

section Definability

variable {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}} {b c : (ℕ → ZFSet.{u}) → ℕ}

theorem definable_old (hee : ee ∈ M.carrier) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) : DefinablePred M.carrier (fun ρ ↦ Old ee (t ρ) (s ρ)) := by
  unfold Old
  tvdef [ht, hs, defTerm_coin, defTerm_apply]

private theorem term_mark (hee : ee ∈ M.carrier)
    (hev : Definable3 M.carrier (fun n x y ↦ de ℕ n = ev x y)) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) : FilterMiller.Term M.carrier (fun ρ ↦ mark ev ee (t ρ) (s ρ)) := by
  unfold mark
  exact term_sInf (V := fun ρ c ↦ ∃ ζ ∈ t ρ, ∃ l : ℕ, c = Nat.pair (ev (t ρ) ζ) l + 1 ∧
    coin (apply ee ζ) l = s ρ) (by tvdef [ht, hs, natFun₂ hev, defTerm_coin, defTerm_apply])

private theorem term_tableCode (hE : E ∈ M.carrier) (hp : p₀ ∈ M.carrier) (hee : ee ∈ M.carrier)
    (ht : DefTerm M.carrier t) (hb : FilterMiller.Term M.carrier b)
    (hc : FilterMiller.Term M.carrier c) :
    FilterMiller.Term M.carrier (fun ρ ↦ tableCode hκ hω E p₀ ee (t ρ) (b ρ) (c ρ)) := by
  unfold tableCode
  exact term_sInf (V := fun ρ v ↦ ∃ m d, v = Nat.pair m d ∧
    IsApprox hκ hω E p₀ (t ρ) (apply ee (t ρ)) (b ρ) (c ρ) m d)
    (by tvdef [ht, hb, hc, definable_isApprox hE hp, defTerm_apply])

private theorem term_marks (hee : ee ∈ M.carrier)
    (hev : Definable3 M.carrier (fun n x y ↦ de ℕ n = ev x y)) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hb : FilterMiller.Term M.carrier b) :
    FilterMiller.Term M.carrier (fun ρ ↦ marks ev ee (t ρ) (s ρ) (b ρ)) := by
  refine Term.finset ?_
  have h : DefinablePred M.carrier (fun ρ ↦ ∃ i : ℕ, i < b (fun n ↦ ρ (n + 1)) ∧
      de ℕ (ρ 0) = Nat.pair i (mark ev ee (t fun n ↦ ρ (n + 1))
        (coin (apply ee (s fun n ↦ ρ (n + 1))) i))) := by
    tvdef [ht, hs, hb, term_mark hee hev, defTerm_coin, defTerm_apply]
  exact h.of_iff fun ρ _ ↦ by simp [marks, eq_comm]

theorem term_typeCode (hE : E ∈ M.carrier) (hp : p₀ ∈ M.carrier) (hee : ee ∈ M.carrier)
    (hev : Definable3 M.carrier (fun n x y ↦ de ℕ n = ev x y)) (ht : DefTerm M.carrier t)
    (hs : DefTerm M.carrier s) (hb : FilterMiller.Term M.carrier b)
    (hc : FilterMiller.Term M.carrier c) :
    FilterMiller.Term M.carrier (fun ρ ↦ typeCode hκ hω ev E p₀ ee (t ρ) (s ρ) (b ρ) (c ρ)) := by
  have h := term_tableCode (hκ := hκ) (hω := hω) hE hp hee hs hb hc
  exact .natPair h (.code (term_marks hee hev ht hs (Term.fst (Term.dec (α := ℕ × ℕ) h))))

end Definability

/-- A name with a finite table is approximated by the table in its code. -/
theorem isApprox_tableCode (h : ∃ m d, IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d) :
    ∃ m d, tableCode hκ hω E p₀ ee ξ n k = Nat.pair m d ∧
      IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d := by
  obtain ⟨m, d, h⟩ := h
  exact Nat.sInf_mem (s := {c | ∃ m d, c = Nat.pair m d ∧
    IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d}) ⟨_, m, d, rfl, h⟩

private theorem mark_spec {y : ZFSet.{u}} (h : Old ee a y) :
    ∃ ζ ∈ a, ∃ l : ℕ, mark ev ee a y = Nat.pair (ev a ζ) l + 1 ∧ coin (apply ee ζ) l = y := by
  obtain ⟨ζ, hζ, l, h⟩ := h
  exact Nat.sInf_mem (s := {c | ∃ ζ ∈ a, ∃ l : ℕ, c = Nat.pair (ev a ζ) l + 1 ∧
    coin (apply ee ζ) l = y}) ⟨_, ζ, hζ, l, rfl, h⟩

private theorem mark_of_not_old {y : ZFSet.{u}} (h : ¬ Old ee a y) : mark ev ee a y = 0 := by
  refine Nat.sInf_eq_zero.mpr (.inr (Set.eq_empty_iff_forall_notMem.mpr ?_))
  rintro _ ⟨ζ, hζ, l, -, hl⟩
  exact h ⟨ζ, hζ, l, hl⟩

private theorem eq_of_mark (hinj : ∀ ζ ∈ a, ∀ ζ' ∈ a, ev a ζ = ev a ζ' → ζ = ζ') {y z : ZFSet.{u}}
    (h : mark ev ee a y = mark ev ee a z) : y = z ∨ (¬ Old ee a y ∧ ¬ Old ee a z) := by
  by_cases hy : Old ee a y <;> by_cases hz : Old ee a z
  · obtain ⟨ζ, hζ, l, h1, rfl⟩ := mark_spec (ev := ev) hy
    obtain ⟨ζ', hζ', l', h2, rfl⟩ := mark_spec (ev := ev) hz
    have h3 := Nat.pair_eq_pair.mp (Nat.succ_injective (h1.symm.trans (h.trans h2)))
    obtain rfl := hinj ζ hζ ζ' hζ' h3.1
    exact .inl (h3.2 ▸ rfl)
  · obtain ⟨ζ, hζ, l, h1, -⟩ := mark_spec (ev := ev) hy
    rw [h1, mark_of_not_old hz] at h
    omega
  · obtain ⟨ζ, hζ, l, h1, -⟩ := mark_spec (ev := ev) hz
    rw [h1, mark_of_not_old hy] at h
    omega
  · exact .inr ⟨hy, hz⟩

/-- Names with the same code have the same finite table, for coins which are the same or do not
have an index in `a`. -/
theorem typeCode_eq (hinj : ∀ ζ ∈ a, ∀ ζ' ∈ a, ev a ζ = ev a ζ' → ζ = ζ')
    (hξ : ∃ m d, IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d)
    (hη : ∃ m d, IsApprox hκ hω E p₀ η (apply ee η) n k m d)
    (h : typeCode hκ hω ev E p₀ ee a ξ n k = typeCode hκ hω ev E p₀ ee a η n k) :
    ∃ m d, IsApprox hκ hω E p₀ ξ (apply ee ξ) n k m d ∧
      IsApprox hκ hω E p₀ η (apply ee η) n k m d ∧
      ∀ i < m, coin (apply ee ξ) i = coin (apply ee η) i ∨
        (¬ Old ee a (coin (apply ee ξ) i) ∧ ¬ Old ee a (coin (apply ee η) i)) := by
  obtain ⟨m, d, h1, h2⟩ := isApprox_tableCode hξ
  obtain ⟨m', d', h3, h4⟩ := isApprox_tableCode hη
  obtain ⟨h5, h6⟩ := Nat.pair_eq_pair.mp h
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (h1.symm.trans (h5.trans h3))
  refine ⟨m, d, h2, h4, fun i hi ↦ eq_of_mark (ev := ev) hinj ?_⟩
  have h6 : marks ev ee a ξ m = marks ev ee a η m := by
    have := congrArg fs h6
    simpa only [fs_code, h1, h3, Nat.unpair_pair] using this
  have h7 : Nat.pair i (mark ev ee a (coin (apply ee ξ) i)) ∈ marks ev ee a η m :=
    h6 ▸ Finset.mem_image_of_mem _ (Finset.mem_range.mpr hi)
  obtain ⟨j, -, hj⟩ := Finset.mem_image.mp h7
  obtain ⟨rfl, h8⟩ := Nat.pair_eq_pair.mp hj
  exact h8.symm

end TopologyByExample.Forcing.RandomTable
