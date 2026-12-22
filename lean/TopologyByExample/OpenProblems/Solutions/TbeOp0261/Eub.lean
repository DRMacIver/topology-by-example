/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Defs
import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Defs

/-!
# Exact upper bounds for sequences longer than the continuum

Let `lam` be a regular cardinal with `2 ^ ℵ₀ < lam`, and let `f α : ℕ → Ordinal` (`α < lam`) be
strictly increasing modulo finite sets. We prove `eubTheorem : EubTheorem`: the sequence has an
exact upper bound `h` modulo finite sets, i.e. `f α <* h` for every `α`, and every `g <* h` lies
below some `f α` modulo finite sets.

This is Kojman's Theorem 9 (*The ABC of pcf*, §4), with the pigeonhole principle for `lam > 2 ^ ℵ₀`
in place of `I[λ]`.

## Proof outline

* `Eub.stabilise`: a map from `[0, lam)` that is monotone for some relation and factors through
  fewer than `lam` values is eventually constant for that relation.
* `Eub.exists_lub`: a least upper bound exists. Otherwise, define by recursion on `ζ < ω₁` upper
  bounds `g ζ`, each a witness that the "countable closure" `cl (T ζ)` of the earlier ones (and of
  the pointwise supremum `g0`) is not least. The closure `cl T` is the stabilised value of
  `α ↦ hT T α`, where `hT T α n` is the least value `u n` (`u ∈ T`) with `f α n ≤ u n`. A uniform
  stabilisation point below `lam` and the well-foundedness of the ordinals give two consecutive
  closures that agree modulo finite sets, a contradiction.
* `Eub.lt_of_isLub`: every least upper bound is exact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0261

open Cardinal Filter Set Ordinal

namespace Eub

/-- Regularity: fewer than `lam` ordinals below `lam.ord` have a common bound below `lam.ord`. -/
theorem exists_bound {lam : Cardinal.{0}} (hlam : lam.IsRegular) {C : Type} (hC : #C < lam)
    (b : C → Ordinal.{0}) (hb : ∀ v, b v < lam.ord) : ∃ β < lam.ord, ∀ v, b v ≤ β :=
  ⟨⨆ v, b v, iSup_lt_of_lt_cof (by rwa [hlam.cof_ord]) hb,
    fun v => le_ciSup (Ordinal.bddAbove_of_small (s := range b)) v⟩

/-- Stabilisation: a map `s` on `[0, lam.ord)`, monotone for a relation `R` and factoring through a
type of fewer than `lam` elements, is eventually `R`-below its value at some point. -/
theorem stabilise {lam : Cardinal.{0}} (hlam : lam.IsRegular) {V : Type*} (R : V → V → Prop)
    (s : Ordinal.{0} → V) (hs : ∀ α β, α ≤ β → β < lam.ord → R (s α) (s β))
    {C : Type} (hC : #C < lam) (c : Ordinal.{0} → C)
    (hc : ∀ α β, α < lam.ord → β < lam.ord → c α = c β → s α = s β) :
    ∃ α₀ < lam.ord, ∀ α, α₀ ≤ α → α < lam.ord → R (s α) (s α₀) := by
  by_contra! H
  have hpos : (0 : Ordinal) < lam.ord := Cardinal.ord_pos.2 hlam.pos
  have hbd : ∀ v : C, ∃ β < lam.ord, ∀ α < lam.ord, c α = v → α < β := by
    intro v
    by_contra! h
    obtain ⟨α₀, hα₀, hcα₀, -⟩ := h 0 hpos
    obtain ⟨α, hα₀α, hα, hR⟩ := H α₀ hα₀
    obtain ⟨z, hz, hcz, hαz⟩ := h α hα
    exact hR (hc z α₀ hz hα₀ (hcz.trans hcα₀.symm) ▸ hs α z hαz hz)
  choose b hb hb' using hbd
  obtain ⟨β, hβ, hβb⟩ := exists_bound hlam hC b hb
  exact (hb' (c β) β hβ rfl).not_ge (hβb _)

/-- Monotonicity modulo finite sets, from strict monotonicity. -/
theorem mono_of_strict {lam : Cardinal.{0}} {f : Ordinal.{0} → ℕ → Ordinal.{0}}
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n) :
    ∀ α β, α ≤ β → β < lam.ord → ∀ᶠ n in atTop, f α n ≤ f β n := by
  intro α β h hβ
  rcases h.eq_or_lt with rfl | h
  · exact Eventually.of_forall fun _ => le_rfl
  · exact (hf α β h hβ).mono fun _ => le_of_lt

/-- `u` is an upper bound, modulo finite sets, of the functions `f α` (`α < lam.ord`). -/
def IsUb (lam : Cardinal.{0}) (f : Ordinal.{0} → ℕ → Ordinal.{0}) (u : ℕ → Ordinal.{0}) :
    Prop :=
  ∀ α < lam.ord, ∀ᶠ n in atTop, f α n ≤ u n

/-- The pointwise supremum of the functions `f α` (`α < lam.ord`). -/
noncomputable def g0 (lam : Cardinal.{0}) (f : Ordinal.{0} → ℕ → Ordinal.{0}) (n : ℕ) :
    Ordinal.{0} :=
  sSup ((fun α => f α n) '' Iio lam.ord)

/-- Each `f α n` is at most `g0 lam f n`. -/
theorem le_g0 {lam : Cardinal.{0}} {f : Ordinal.{0} → ℕ → Ordinal.{0}} {α : Ordinal.{0}}
    (hα : α < lam.ord) (n : ℕ) : f α n ≤ g0 lam f n :=
  le_csSup Ordinal.bddAbove_of_small ⟨α, hα, rfl⟩

/-- `hT f T α n` is the least value `u n`, `u ∈ T`, with `f α n ≤ u n`. -/
noncomputable def hT (f : Ordinal.{0} → ℕ → Ordinal.{0}) (T : Set (ℕ → Ordinal.{0}))
    (α : Ordinal.{0}) (n : ℕ) : Ordinal.{0} :=
  sInf ((fun u : ℕ → Ordinal.{0} => u n) '' {u | u ∈ T ∧ f α n ≤ u n})

section hT

variable {lam : Cardinal.{0}} {f : Ordinal.{0} → ℕ → Ordinal.{0}}

/-- `hT f T α n` is at most any admissible value `u n`. -/
theorem hT_le {T : Set (ℕ → Ordinal.{0})} {u : ℕ → Ordinal.{0}} (hu : u ∈ T) {α : Ordinal.{0}}
    {n : ℕ} (h : f α n ≤ u n) : hT f T α n ≤ u n :=
  csInf_le' ⟨u, ⟨hu, h⟩, rfl⟩

/-- If `g0 ∈ T`, the infimum defining `hT f T α n` is attained. -/
theorem exists_hT_eq {T : Set (ℕ → Ordinal.{0})} (hT0 : g0 lam f ∈ T) {α : Ordinal.{0}}
    (hα : α < lam.ord) (n : ℕ) : ∃ u ∈ T, f α n ≤ u n ∧ hT f T α n = u n := by
  obtain ⟨u, ⟨hu, h⟩, e⟩ := csInf_mem
    (s := (fun u : ℕ → Ordinal.{0} => u n) '' {u | u ∈ T ∧ f α n ≤ u n})
    ⟨_, ⟨_, ⟨hT0, le_g0 hα n⟩, rfl⟩⟩
  exact ⟨u, hu, h, e.symm⟩

/-- If `g0 ∈ T`, then `f α n ≤ hT f T α n`. -/
theorem le_hT {T : Set (ℕ → Ordinal.{0})} (hT0 : g0 lam f ∈ T) {α : Ordinal.{0}}
    (hα : α < lam.ord) (n : ℕ) : f α n ≤ hT f T α n := by
  obtain ⟨u, -, h, e⟩ := exists_hT_eq hT0 hα n
  exact e ▸ h

/-- `hT` is antitone in the set `T`. -/
theorem hT_anti {T T' : Set (ℕ → Ordinal.{0})} (hTT' : T ⊆ T') (hT0 : g0 lam f ∈ T)
    {α : Ordinal.{0}} (hα : α < lam.ord) (n : ℕ) : hT f T' α n ≤ hT f T α n := by
  obtain ⟨u, hu, h, e⟩ := exists_hT_eq hT0 hα n
  exact e ▸ hT_le (hTT' hu) h

/-- `hT` is monotone in `f α n`. -/
theorem hT_mono {T : Set (ℕ → Ordinal.{0})} (hT0 : g0 lam f ∈ T) {α β : Ordinal.{0}}
    (hβ : β < lam.ord) {n : ℕ} (h : f α n ≤ f β n) : hT f T α n ≤ hT f T β n := by
  obtain ⟨u, hu, h', e⟩ := exists_hT_eq hT0 hβ n
  exact e ▸ hT_le hu (h.trans h')

end hT

/-- A stabilisation point of `α ↦ hT f T α` (junk if there is none). -/
noncomputable def stab (lam : Cardinal.{0}) (f : Ordinal.{0} → ℕ → Ordinal.{0})
    (T : Set (ℕ → Ordinal.{0})) : Ordinal.{0} :=
  Classical.epsilon fun α₀ => α₀ < lam.ord ∧
    ∀ α, α₀ ≤ α → α < lam.ord → ∀ᶠ n in atTop, hT f T α n ≤ hT f T α₀ n

/-- The closure of a set `T` of functions: the stabilised value of `α ↦ hT f T α`. -/
noncomputable def cl (lam : Cardinal.{0}) (f : Ordinal.{0} → ℕ → Ordinal.{0})
    (T : Set (ℕ → Ordinal.{0})) : ℕ → Ordinal.{0} :=
  hT f T (stab lam f T)

section closure

variable {lam : Cardinal.{0}} {f : Ordinal.{0} → ℕ → Ordinal.{0}}

/-- For countable `T ∋ g0`, `stab lam f T` is a stabilisation point of `α ↦ hT f T α`. -/
theorem stab_spec (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {T : Set (ℕ → Ordinal.{0})} (hTc : T.Countable) (hT0 : g0 lam f ∈ T) :
    stab lam f T < lam.ord ∧ ∀ α, stab lam f T ≤ α → α < lam.ord →
      ∀ᶠ n in atTop, hT f T α n ≤ hT f T (stab lam f T) n := by
  refine Classical.epsilon_spec (p := fun α₀ => α₀ < lam.ord ∧
    ∀ α, α₀ ≤ α → α < lam.ord → ∀ᶠ n in atTop, hT f T α n ≤ hT f T α₀ n) ?_
  obtain ⟨e, rfl⟩ := hTc.exists_eq_range ⟨_, hT0⟩
  have hex : ∀ α < lam.ord, ∀ n, ∃ k, e k n = hT f (range e) α n := by
    intro α hα n
    obtain ⟨u, ⟨k, rfl⟩, -, h⟩ := exists_hT_eq hT0 hα n
    exact ⟨k, h.symm⟩
  classical
  let c : Ordinal.{0} → ℕ → ℕ := fun α n =>
    if h : ∃ k, e k n = hT f (range e) α n then Nat.find h else 0
  have hcspec : ∀ α < lam.ord, ∀ n, e (c α n) n = hT f (range e) α n := by
    intro α hα n
    have h := hex α hα n
    simp only [c, h, ↓reduceDIte]
    exact Nat.find_spec h
  have hC : #(ℕ → ℕ) < lam := by
    rwa [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0,
      ← Cardinal.two_power_aleph0]
  refine stabilise hlam (fun u v : ℕ → Ordinal.{0} => ∀ᶠ n in atTop, u n ≤ v n)
    (hT f (range e)) ?_ hC c ?_
  · intro α β hαβ hβ
    exact (mono_of_strict hf α β hαβ hβ).mono fun n h => hT_mono hT0 hβ h
  · intro α β hα hβ h
    funext n
    rw [← hcspec α hα n, ← hcspec β hβ n, h]

/-- The closure of a countable set containing `g0` is an upper bound. -/
theorem isUb_cl (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {T : Set (ℕ → Ordinal.{0})} (hTc : T.Countable) (hT0 : g0 lam f ∈ T) :
    IsUb lam f (cl lam f T) := by
  obtain ⟨hs, hs'⟩ := stab_spec hlam hc hf hTc hT0
  intro α hα
  have hβ : max α (stab lam f T) < lam.ord := max_lt hα hs
  filter_upwards [mono_of_strict hf α _ (le_max_left _ _) hβ,
    hs' _ (le_max_right _ _) hβ] with n h1 h2
  exact h1.trans ((le_hT hT0 hβ n).trans h2)

/-- The closure of `T` lies below every upper bound in `T`, modulo finite sets. -/
theorem cl_le (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {T : Set (ℕ → Ordinal.{0})} (hTc : T.Countable) (hT0 : g0 lam f ∈ T)
    {u : ℕ → Ordinal.{0}} (hu : u ∈ T) (hub : IsUb lam f u) :
    ∀ᶠ n in atTop, cl lam f T n ≤ u n :=
  (hub _ (stab_spec hlam hc hf hTc hT0).1).mono fun _ h => hT_le hu h

/-- The closure is below `hT f T α` beyond the stabilisation point. -/
theorem cl_le_hT
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {T : Set (ℕ → Ordinal.{0})} (hT0 : g0 lam f ∈ T)
    {α : Ordinal.{0}} (hsα : stab lam f T ≤ α) (hα : α < lam.ord) :
    ∀ᶠ n in atTop, cl lam f T n ≤ hT f T α n :=
  (mono_of_strict hf _ _ hsα hα).mono fun _ h => hT_mono hT0 hα h

/-- Beyond the stabilisation point, `hT f T α` is below the closure. -/
theorem hT_le_cl (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {T : Set (ℕ → Ordinal.{0})} (hTc : T.Countable) (hT0 : g0 lam f ∈ T)
    {α : Ordinal.{0}} (hsα : stab lam f T ≤ α) (hα : α < lam.ord) :
    ∀ᶠ n in atTop, hT f T α n ≤ cl lam f T n :=
  (stab_spec hlam hc hf hTc hT0).2 α hsα hα

end closure

/-- Definition by well-founded recursion of a sequence whose value at `ζ` is `F` applied to the set
of its earlier values. -/
noncomputable def seq (F : Set (ℕ → Ordinal.{0}) → ℕ → Ordinal.{0}) :
    Ordinal.{0} → ℕ → Ordinal.{0} :=
  wellFounded_lt.fix fun ζ IH => F {x | ∃ ξ, ∃ h : ξ < ζ, IH ξ h = x}

/-- The recursion equation for `seq`. -/
theorem seq_eq (F : Set (ℕ → Ordinal.{0}) → ℕ → Ordinal.{0}) (ζ : Ordinal.{0}) :
    seq F ζ = F (seq F '' Iio ζ) := by
  rw [seq, WellFounded.fix_eq]
  congr 1
  ext x
  simp

/-- A least upper bound exists. -/
theorem exists_lub {lam : Cardinal.{0}} (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    {f : Ordinal.{0} → ℕ → Ordinal.{0}}
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n) :
    ∃ g, IsUb lam f g ∧ ∀ u, IsUb lam f u → ∀ᶠ n in atTop, g n ≤ u n := by
  by_contra hno
  have hno' : ∀ g, IsUb lam f g → ∃ u, IsUb lam f u ∧ ¬ ∀ᶠ n in atTop, g n ≤ u n := by
    intro g hg
    by_contra h
    exact hno ⟨g, hg, fun u hu => by_contra fun h' => h ⟨u, hu, h'⟩⟩
  let nxt : (ℕ → Ordinal.{0}) → ℕ → Ordinal.{0} := fun u =>
    Classical.epsilon fun v => IsUb lam f v ∧ ¬ ∀ᶠ n in atTop, u n ≤ v n
  let g := seq fun T => nxt (cl lam f (insert (g0 lam f) T))
  let Tz : Ordinal.{0} → Set (ℕ → Ordinal.{0}) := fun ζ => insert (g0 lam f) (g '' Iio ζ)
  have hgz : ∀ ζ, g ζ = nxt (cl lam f (Tz ζ)) := fun ζ => seq_eq _ ζ
  have hTc : ∀ ζ < ω₁, (Tz ζ).Countable := fun ζ hζ =>
    ((countable_Iio_of_lt_omega_one hζ).image g).insert _
  have hT0 : ∀ ζ, g0 lam f ∈ Tz ζ := fun ζ => mem_insert _ _
  have hg : ∀ ζ < ω₁, IsUb lam f (g ζ) ∧ ¬ ∀ᶠ n in atTop, cl lam f (Tz ζ) n ≤ g ζ n := by
    intro ζ hζ
    rw [hgz ζ]
    exact Classical.epsilon_spec (hno' _ (isUb_cl hlam hc hf (hTc ζ hζ) (hT0 ζ)))
  -- a uniform stabilisation point
  let S : Set Ordinal.{0} := (fun ζ => stab lam f (Tz ζ)) '' Iio ω₁
  have hSlt : ∀ x ∈ S, x < lam.ord := by
    rintro _ ⟨ζ, hζ, rfl⟩
    exact (stab_spec hlam hc hf (hTc ζ hζ) (hT0 ζ)).1
  have hS : #S < (Ordinal.lift.{1} lam.ord).cof := by
    rw [← Ordinal.lift_cof, hlam.cof_ord]
    refine mk_image_le.trans_lt ?_
    rw [Ordinal.cardinalMk_Iio, Ordinal.card_omega, Cardinal.lift_lt]
    exact (aleph_one_le_continuum.trans_eq Cardinal.two_power_aleph0.symm).trans_lt hc
  set αs := sSup S with hαs
  have hαslt : αs < lam.ord := sSup_lt_of_lt_cof hS hSlt
  have hle_αs : ∀ ζ < ω₁, stab lam f (Tz ζ) ≤ αs := fun ζ hζ =>
    le_csSup Ordinal.bddAbove_of_small ⟨ζ, hζ, rfl⟩
  -- the antitone ordinal sequences `ζ ↦ hT (Tz ζ) αs n`
  have hanti : ∀ ζ ζ', ζ ≤ ζ' → ∀ n, hT f (Tz ζ') αs n ≤ hT f (Tz ζ) αs n := by
    intro ζ ζ' h n
    refine hT_anti ?_ (hT0 ζ) hαslt n
    exact insert_subset_insert (image_mono (Iio_subset_Iio h))
  have hmin : ∀ n, ∃ ζn < ω₁, ∀ ζ < ω₁, hT f (Tz ζn) αs n ≤ hT f (Tz ζ) αs n := by
    intro n
    obtain ⟨_, ⟨ζn, hζn, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      ((fun ζ => hT f (Tz ζ) αs n) '' Iio ω₁) ⟨_, ⟨0, omega_pos 1, rfl⟩⟩
    refine ⟨ζn, hζn, fun ζ hζ => ?_⟩
    exact not_lt.1 (hmin _ ⟨ζ, hζ, rfl⟩)
  choose ζn hζn hζnmin using hmin
  set ζs := ⨆ n, ζn n with hζs
  have hζslt : ζs < ω₁ := iSup_lt_omega_one hζn
  have hζs1 : ζs + 1 < ω₁ := (isSuccLimit_omega 1).add_one_lt hζslt
  have hstep : ∀ n, hT f (Tz ζs) αs n ≤ hT f (Tz (ζs + 1)) αs n := fun n =>
    (hanti _ _ (le_ciSup (Ordinal.bddAbove_of_small (s := range ζn)) n) n).trans (hζnmin n _ hζs1)
  obtain ⟨hub, hnot⟩ := hg ζs hζslt
  apply hnot
  have hmem : g ζs ∈ Tz (ζs + 1) := mem_insert_of_mem _ ⟨ζs, lt_add_one ζs, rfl⟩
  filter_upwards [cl_le_hT hf (hT0 _) (hle_αs _ hζslt) hαslt,
    hT_le_cl hlam hc hf (hTc _ hζs1) (hT0 _) (hle_αs _ hζs1) hαslt,
    cl_le hlam hc hf (hTc _ hζs1) (hT0 _) hmem hub] with n h1 h2 h3
  exact h1.trans ((hstep n).trans (h2.trans h3))

/-- A least upper bound is exact: every function below it modulo finite sets lies below some
`f α` modulo finite sets. -/
theorem lt_of_isLub {lam : Cardinal.{0}} (hlam : lam.IsRegular) (hc : 2 ^ ℵ₀ < lam)
    {f : Ordinal.{0} → ℕ → Ordinal.{0}}
    (hf : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n)
    {g : ℕ → Ordinal.{0}} (hg : IsUb lam f g)
    (hlub : ∀ u, IsUb lam f u → ∀ᶠ n in atTop, g n ≤ u n)
    {g' : ℕ → Ordinal.{0}} (hg' : ∀ᶠ n in atTop, g' n < g n) :
    ∃ α < lam.ord, ∀ᶠ n in atTop, g' n < f α n := by
  let B : Ordinal.{0} → Set ℕ := fun α => {n | g' n < f α n}
  have hC : #(Set ℕ) < lam := by
    rwa [Cardinal.mk_set, Cardinal.mk_nat]
  obtain ⟨α₀, hα₀, hstab⟩ := stabilise hlam (fun A A' : Set ℕ => ∀ᶠ n in atTop, n ∈ A → n ∈ A')
    B (fun α β hαβ hβ => (mono_of_strict hf α β hαβ hβ).mono fun n h hn =>
      lt_of_lt_of_le hn h) hC B (fun _ _ _ _ h => h)
  by_cases hB : ∀ᶠ n in atTop, n ∈ B α₀
  · exact ⟨α₀, hα₀, hB⟩
  exfalso
  classical
  let g'' : ℕ → Ordinal.{0} := fun n => if n ∈ B α₀ then g n else g' n
  have hub : IsUb lam f g'' := by
    intro α hα
    have hβ : max α α₀ < lam.ord := max_lt hα hα₀
    filter_upwards [mono_of_strict hf α _ (le_max_left _ _) hβ, hstab _ (le_max_right _ _) hβ,
      hg _ hβ] with n h1 h2 h3
    refine h1.trans ?_
    by_cases hn : n ∈ B α₀
    · simp only [g'', hn, ↓reduceIte]
      exact h3
    · have : n ∉ B (max α α₀) := fun h => hn (h2 h)
      simp only [g'', hn, ↓reduceIte]
      exact not_lt.1 this
  have h := hlub g'' hub
  rw [not_eventually] at hB
  obtain ⟨n, h3, h1, h2⟩ := (hB.and_eventually (h.and hg')).exists
  have : g'' n = g' n := by simp only [g'', h3, ↓reduceIte]
  exact (lt_irrefl _ ((h2.trans_le h1).trans_eq this))

end Eub

open Eub in
/-- The exact upper bound theorem for strictly increasing sequences modulo finite sets, indexed by
a regular cardinal greater than the continuum. -/
theorem eubTheorem : EubTheorem := by
  intro lam hlam hc f hf
  obtain ⟨g, hg, hlub⟩ := exists_lub hlam hc hf
  refine ⟨g, fun α hα => ?_, fun g' hg' => lt_of_isLub hlam hc hf hg hlub hg'⟩
  have hα1 : α + 1 < lam.ord := (isSuccLimit_ord hlam.aleph0_le).add_one_lt hα
  filter_upwards [hf α (α + 1) (lt_add_one α) hα1, hg _ hα1] with n h1 h2
  exact h1.trans_le h2

end TopologyByExample.OpenProblems.Solutions.TbeOp0261
