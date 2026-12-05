import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_19

open Set Topology

namespace Engelking

-- LOCAL DEF: the set `F` of countable limit ordinals, viewed inside `W₀ = W ∖ {ω₁}`. Limit means
-- nonzero and not a successor; countable means the set of smaller ordinals is countable.
/-- Engelking 3.1.27.e. The set `F` of all countable limit ordinal numbers, as a subset of `W₀`. -/
def ordinalW0CountableLimits : Set ↥ordinalW0 :=
  {x | 0 < x.1.1 ∧ Order.IsSuccLimit x.1.1 ∧ (Set.Iio x.1.1).Countable}

/-! ## Private helpers -/

/-- A set all of whose points are isolated (in the sense of open singletons) is open. -/
private lemma isOpen_of_singletons {Y : Type*} [TopologicalSpace Y] (E : Set Y)
    (h : ∀ x ∈ E, IsOpen ({x} : Set Y)) : IsOpen E := by
  rw [← Set.biUnion_of_singleton E]
  exact isOpen_biUnion h

/-- Every point of `W₀` is an ordinal strictly below `ω₁`. -/
private lemma lt_omega1_of_mem_W0 (x : ↥ordinalW0) : x.1.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2

/-- Ordinals below `ω₁` have countably many predecessors. -/
private lemma countable_Iio_of_lt_omega1 (a : Ordinal) (h : a < Ordinal.omega 1) :
    (Set.Iio a).Countable :=
  Cardinal.countable_Iio_of_lt_omega_one h

/-- A point of `W` which is not a successor limit is isolated in `W`, provided it is `0` or a
successor. -/
private lemma isOpen_singleton_of_not_succLimit (x : OrdinalW) (hnl : ¬ Order.IsSuccLimit x.1) :
    IsOpen ({x} : Set OrdinalW) := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit x.1 with h | ⟨b, hb⟩ | h
  · have hx : x = ordinalWZero := Subtype.ext h
    rw [hx]
    exact isOpen_ordinalWZero
  · have hbx : b < x.1 := by
      rw [← hb]
      exact Order.lt_succ b
    have hb1 : b ≤ Ordinal.omega 1 := le_trans hbx.le (Set.mem_Iic.1 x.2)
    let y : OrdinalW := ⟨b, Set.mem_Iic.2 hb1⟩
    have hyx : y < x := hbx
    have hset : {z : OrdinalW | y < z ∧ z ≤ x} = {x} := by
      ext z
      constructor
      · rintro ⟨h1, h2⟩
        have h1' : b < z.1 := h1
        have h2' : z.1 ≤ x.1 := h2
        have hsz : x.1 ≤ z.1 := by
          rw [← hb]
          exact Order.succ_le_of_lt h1'
        exact Set.mem_singleton_iff.2 (Subtype.ext (le_antisymm h2' hsz))
      · intro hz
        rw [Set.mem_singleton_iff] at hz
        rw [hz]
        exact ⟨hyx, le_rfl⟩
    exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨y, x, hyx, hset.symm⟩)
  · exact absurd h hnl

/-- A singleton of `W` that is open in `W` is open in its subspace `W₀`. -/
private lemma isOpen_singleton_W0 (x : ↥ordinalW0) (h : IsOpen ({x.1} : Set OrdinalW)) :
    IsOpen ({x} : Set ↥ordinalW0) := by
  have hpre : ({x} : Set ↥ordinalW0) = Subtype.val ⁻¹' {x.1} := by
    ext y
    simp [Subtype.ext_iff]
  rw [hpre]
  exact h.preimage continuous_subtype_val

/-- Neighbourhood basis at a non-zero point of `W`: an open set containing `s` contains a
half-open segment `(y, s]` with `y < s`. -/
private lemma nbhd_of_isOpen_ordinalW {U : Set OrdinalW} (hU : IsOpen U) :
    ∀ s ∈ U, s ≠ ordinalWZero → ∃ y : OrdinalW, y < s ∧ ∀ z : OrdinalW, y < z → z ≤ s → z ∈ U := by
  have key : ∀ V : Set OrdinalW, TopologicalSpace.GenerateOpen ordinalWBase V →
      ∀ s ∈ V, s ≠ ordinalWZero →
        ∃ y : OrdinalW, y < s ∧ ∀ z : OrdinalW, y < z → z ≤ s → z ∈ V := by
    intro V hV
    induction hV with
    | basic u hu =>
      intro s hs hs0
      rcases hu with ⟨y, x, hyx, rfl⟩ | h
      · exact ⟨y, hs.1, fun z hz1 hz2 => ⟨hz1, hz2.trans hs.2⟩⟩
      · rw [Set.mem_singleton_iff] at h
        rw [h, Set.mem_singleton_iff] at hs
        exact absurd hs hs0
    | univ =>
      intro s _ hs0
      have hz0 : (0 : Ordinal) ≤ s.1 := zero_le
      have hpos : ordinalWZero < s :=
        lt_of_le_of_ne (show ordinalWZero ≤ s from hz0) (fun h => hs0 h.symm)
      exact ⟨ordinalWZero, hpos, fun _ _ _ => trivial⟩
    | inter u v _ _ ihu ihv =>
      intro s hs hs0
      obtain ⟨y1, hy1, h1⟩ := ihu s hs.1 hs0
      obtain ⟨y2, hy2, h2⟩ := ihv s hs.2 hs0
      refine ⟨max y1 y2, max_lt hy1 hy2, fun z hz1 hz2 => ⟨?_, ?_⟩⟩
      · exact h1 z (lt_of_le_of_lt (le_max_left _ _) hz1) hz2
      · exact h2 z (lt_of_le_of_lt (le_max_right _ _) hz1) hz2
    | sUnion S _ ih =>
      intro s hs hs0
      obtain ⟨t, htS, hst⟩ := hs
      obtain ⟨y, hy, h⟩ := ih t htS s hst hs0
      exact ⟨y, hy, fun z hz1 hz2 => ⟨t, htS, h z hz1 hz2⟩⟩
  intro s hs hs0
  exact key U hU s hs hs0

/-! ## The statements of Engelking 3.1.27.e -/

/-- Engelking 3.1.27.e. The set `F` of countable limit ordinals is closed in `W₀`. -/
theorem ordinalW0CountableLimits_isClosed : IsClosed ordinalW0CountableLimits := by
  rw [← isOpen_compl_iff]
  apply isOpen_of_singletons
  intro x hx
  apply isOpen_singleton_W0
  apply isOpen_singleton_of_not_succLimit
  intro hl
  exact hx ⟨hl.pos, hl, countable_Iio_of_lt_omega1 _ (lt_omega1_of_mem_W0 x)⟩

/-- Engelking 3.1.27.e. There is no continuous function `f : W₀ → I` whose zero set is exactly `F`. -/
theorem not_exists_continuous_zeroSet_ordinalW0CountableLimits :
    ¬ ∃ f : ↥ordinalW0 → unitInterval, Continuous f ∧ f ⁻¹' {0} = ordinalW0CountableLimits := by
  rintro ⟨f, hf, hpre⟩
  have hmem : ∀ x : ↥ordinalW0, f x = 0 ↔ x ∈ ordinalW0CountableLimits := fun x => by
    simpa using Set.ext_iff.1 hpre x
  have hgc : Continuous fun x : ↥ordinalW0 => ((f x : unitInterval) : ℝ) :=
    continuous_subtype_val.comp hf
  -- Step 1: there is a fixed `ε = 1/(n+1)` such that `f ≥ ε` at successor points above any
  -- given point. Otherwise, the countably many bounds would be dominated by one successor.
  have hA : ∃ n : ℕ, ∀ γ : ↥ordinalW0, ∃ β : ↥ordinalW0,
      γ < β ∧ 1 / ((n : ℝ) + 1) ≤ ((f β : unitInterval) : ℝ) := by
    by_contra hcon
    push Not at hcon
    choose γn hγn using hcon
    have hΓ : (⨆ n : ℕ, (γn n).1.1) < Ordinal.omega 1 :=
      Ordinal.iSup_lt_omega_one fun n => lt_omega1_of_mem_W0 (γn n)
    have hsucc : Order.succ (⨆ n : ℕ, (γn n).1.1) < Ordinal.omega 1 :=
      (Cardinal.isSuccLimit_omega 1).succ_lt hΓ
    let β : ↥ordinalW0 :=
      ⟨⟨Order.succ (⨆ n : ℕ, (γn n).1.1), Set.mem_Iic.2 hsucc.le⟩, ne_of_lt hsucc⟩
    have hβF : β ∉ ordinalW0CountableLimits := by
      intro hβ
      obtain ⟨_, hl, _⟩ := hβ
      exact lt_irrefl _ (hl.succ_lt (Order.lt_succ _))
    have hfβ : f β ≠ 0 := fun h => hβF ((hmem β).1 h)
    have hpos : 0 < ((f β : unitInterval) : ℝ) :=
      lt_of_le_of_ne (unitInterval.nonneg _) (fun h => hfβ (Subtype.ext h.symm))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    have hlt : γn n < β := by
      show (γn n).1.1 < Order.succ (⨆ n : ℕ, (γn n).1.1)
      exact lt_of_le_of_lt (Ordinal.le_iSup (fun n : ℕ => (γn n).1.1) n) (Order.lt_succ _)
    have h2 := hγn n β hlt
    linarith
  obtain ⟨n, hn⟩ := hA
  choose nxt hlt hge using hn
  -- Step 2: a strictly increasing sequence of points with `f ≥ ε` (after the first one).
  have h0 : (0 : Ordinal) ≠ Ordinal.omega 1 := fun h =>
    (Cardinal.isSuccLimit_omega 1).ne_bot (by rw [bot_eq_zero]; exact h.symm)
  let z0 : ↥ordinalW0 := ⟨ordinalWZero, h0⟩
  let a : ℕ → ↥ordinalW0 := fun k => nxt^[k] z0
  have ha_succ : ∀ k, a (k + 1) = nxt (a k) := fun k => Function.iterate_succ_apply' nxt k z0
  have hmono : StrictMono a :=
    strictMono_nat_of_lt_succ fun k => by rw [ha_succ]; exact hlt _
  have hlt_a : ∀ k, (a k).1.1 < (a (k + 1)).1.1 := fun k => hmono (Nat.lt_succ_self k)
  let s0 : Ordinal := ⨆ k : ℕ, (a k).1.1
  have hs0lt : s0 < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one fun k => lt_omega1_of_mem_W0 (a k)
  have hle : ∀ k, (a k).1.1 ≤ s0 := fun k => Ordinal.le_iSup (fun k : ℕ => (a k).1.1) k
  -- the supremum `s0` is a countable successor limit
  have hsl : Order.IsSuccLimit s0 := by
    rcases Ordinal.zero_or_succ_or_isSuccLimit s0 with h | ⟨b, hb⟩ | h
    · exfalso
      have h1 : (a 0).1.1 < s0 := lt_of_lt_of_le (hlt_a 0) (hle 1)
      rw [h] at h1
      exact absurd h1 (not_lt.2 zero_le)
    · exfalso
      have hb' : b < s0 := by
        rw [← hb]
        exact Order.lt_succ b
      obtain ⟨k, hk⟩ := Ordinal.lt_iSup_iff.1 hb'
      have hsk : s0 ≤ (a k).1.1 := by
        rw [← hb]
        exact Order.succ_le_of_lt hk
      exact lt_irrefl s0 (lt_of_le_of_lt hsk (lt_of_lt_of_le (hlt_a k) (hle (k + 1))))
    · exact h
  let s : ↥ordinalW0 := ⟨⟨s0, Set.mem_Iic.2 hs0lt.le⟩, ne_of_lt hs0lt⟩
  have hsF : s ∈ ordinalW0CountableLimits :=
    ⟨hsl.pos, hsl, countable_Iio_of_lt_omega1 s0 hs0lt⟩
  have hfs : ((f s : unitInterval) : ℝ) = 0 := by
    simp [(hmem s).2 hsF]
  -- Step 3: `f` is continuous at `s`, but `f ≥ ε` along the sequence converging to `s`.
  have hopen : IsOpen {x : ↥ordinalW0 | ((f x : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1)} :=
    isOpen_lt hgc continuous_const
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hopen
  have hsV : s.1 ∈ V := by
    have hs' : s ∈ Subtype.val ⁻¹' V := by
      rw [hVeq]
      show ((f s : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1)
      rw [hfs]
      positivity
    exact hs'
  have hne : s.1 ≠ ordinalWZero := fun h => hsl.ne_zero (congrArg Subtype.val h)
  obtain ⟨y, hy, hyV⟩ := nbhd_of_isOpen_ordinalW hVo s.1 hsV hne
  have hyS : y.1 < s0 := hy
  obtain ⟨k, hk⟩ := Ordinal.lt_iSup_iff.1 hyS
  have hy' : y < (a (k + 1)).1 := lt_of_lt_of_le hk (hlt_a k).le
  have hle' : (a (k + 1)).1 ≤ s.1 := hle (k + 1)
  have hmem' : a (k + 1) ∈ Subtype.val ⁻¹' V := hyV _ hy' hle'
  rw [hVeq] at hmem'
  have h2 : ((f (a (k + 1)) : unitInterval) : ℝ) < 1 / ((n : ℝ) + 1) := hmem'
  have h3 : 1 / ((n : ℝ) + 1) ≤ ((f (a (k + 1)) : unitInterval) : ℝ) := by
    rw [ha_succ]
    exact hge (a k)
  exact absurd h2 (not_lt.2 h3)

/-- Engelking 3.1.27.e. The space `W₀` is not perfectly normal. -/
theorem not_isPerfectlyNormal_ordinalW0 : ¬ IsPerfectlyNormal ↥ordinalW0 := by
  intro h
  have : T1Space ↥ordinalW0 := h.1.1
  have hV := (vedenissoff_tfae (X := ↥ordinalW0)).out 1 3
  obtain ⟨f, hf, hF⟩ := hV.1 h ordinalW0CountableLimits ordinalW0CountableLimits_isClosed
  exact not_exists_continuous_zeroSet_ordinalW0CountableLimits ⟨f, hf, hF.symm⟩

/-- Engelking 3.1.27.e. The space `W` is not perfectly normal either. -/
theorem not_isPerfectlyNormal_ordinalW : ¬ IsPerfectlyNormal OrdinalW := by
  intro h
  have : T1Space OrdinalW := h.1.1
  -- `C` is the set of `ω₁` together with the countable limit ordinals; it is closed in `W`.
  set C : Set OrdinalW := {x | x.1 = Ordinal.omega 1 ∨ (0 < x.1 ∧ Order.IsSuccLimit x.1)} with hCdef
  have hCc : IsClosed C := by
    rw [← isOpen_compl_iff]
    apply isOpen_of_singletons
    intro x hx
    apply isOpen_singleton_of_not_succLimit
    intro hl
    exact hx (Or.inr ⟨hl.pos, hl⟩)
  have hV := (vedenissoff_tfae (X := OrdinalW)).out 1 3
  obtain ⟨g, hg, hC⟩ := hV.1 h C hCc
  apply not_exists_continuous_zeroSet_ordinalW0CountableLimits
  refine ⟨fun x => g x.1, hg.comp continuous_subtype_val, ?_⟩
  ext x
  have hx1 : x.1.1 ≠ Ordinal.omega 1 := x.2
  have hiff : x.1 ∈ C ↔ g x.1 = 0 := by
    rw [hC]
    exact Iff.rfl
  show g x.1 = 0 ↔ x ∈ ordinalW0CountableLimits
  rw [← hiff]
  constructor
  · rintro (h1 | ⟨h1, h2⟩)
    · exact absurd h1 hx1
    · exact ⟨h1, h2, countable_Iio_of_lt_omega1 _ (lt_omega1_of_mem_W0 x)⟩
  · rintro ⟨h1, h2, _⟩
    exact Or.inr ⟨h1, h2⟩

end Engelking
