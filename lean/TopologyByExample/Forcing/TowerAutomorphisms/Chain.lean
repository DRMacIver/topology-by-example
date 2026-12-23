/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import Mathlib.Data.Finset.Max

/-!
# Normal conditions in a generic filter

If a normal condition belongs to a generic filter, then its value at each coordinate is a condition
of the tower forcing of this stage. The promises there are kept by the permutation of the previous
coordinate of the support. From the height of the condition on, the new permutation keeps all
promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ ζ ν p q L : ZFSet.{u}} {n m : ℕ}

/-- A finite nonempty set of ordinals has a largest element. -/
theorem exists_max {S : Set ZFSet.{u}} (hf : S.Finite) (hne : S.Nonempty)
    (ho : ∀ x ∈ S, x.IsOrdinal) : ∃ x ∈ S, ∀ y ∈ S, y ∈ x ∨ y = x := by
  obtain ⟨x, hx, h⟩ := hf.toFinset.exists_max_image ZFSet.rank (hf.toFinset_nonempty.mpr hne)
  simp only [Set.Finite.mem_toFinset] at hx h
  refine ⟨x, hx, fun y hy ↦ ?_⟩
  rcases (ho y hy).mem_trichotomous (ho x hx) with h' | h' | h'
  · exact .inl h'
  · exact .inr h'
  · exact absurd (ZFSet.rank_lt_of_mem h') (h y hy).not_gt

/-- The stem of a normal condition in the filter is a part of the permutation. -/
theorem NormalAt.sub_tow (h : NormalAt D n L p) (hp : p ∈ K) (hγ : γ ∈ dom p) (i j : ℕ)
    (hij : D.st γ (apply p γ) i j) : tow D K γ i j :=
  ⟨p, hp, ⟨n, L, h⟩, hγ, hij⟩

/-- The height of a normal condition in the filter is a cut of the permutations. -/
theorem NormalAt.cut_tow (h : NormalAt D n L p) (hp : p ∈ K) (hγ : γ ∈ dom p) :
    Cut (tow D K γ) n :=
  (h.stem γ hγ).cut.mono (h.sub_tow hp hγ)

/-- The facts about the stage `γ` proved by induction. -/
private structure Fine (D : Code.{u}) (K : Set ZFSet.{u}) (γ : ZFSet.{u}) : Prop where
  act : ∀ p ∈ K, ∀ n L, NormalAt D n L p → γ ∈ dom p → Act D K γ (apply p γ)
  inj : Inj (tow D K γ)
  follows : ∀ p ∈ K, ∀ n L, NormalAt D n L p → γ ∈ dom p → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ →
    Follows n (tow D K γ) (tow D K ζ) (ev K ν)

private theorem act_of_fine (ok : D.Ok N.carrier) (hα : B.Index α)
    (hp : p ∈ fsDomain N.carrier α) (hpK : p ∈ K) (hn : NormalAt D n L p) (hγα : γ.IsOrdinal)
    (hfine : ∀ β ∈ γ, β ∈ dom p → Fine D K β) : Coh D K γ (low L γ) n := by
  by_cases h0 : low L γ = ∅
  · exact .inl h0
  refine .inr ?_
  obtain ⟨-, hfin, hsub, -⟩ := cond_spec hα hp
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left h0
  obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hn.mem x (low_subset hx)
  have hx := pair_mem_low.mp hx
  obtain ⟨β, ⟨hβ, hβγ⟩, hmax⟩ := exists_max (S := {β | β ∈ dom p ∧ β ∈ γ})
    (hfin.subset fun _ h ↦ h.1) ⟨ζ, hn.level ζ ν hx.1, hx.2⟩ fun _ h ↦ hγα.mem h.2
  have hF := hfine β hβγ hβ
  refine ⟨β, hβγ, hn.cut_tow hpK hβ, fun ζ ν hx ↦ ?_⟩
  have hx := pair_mem_low.mp hx
  rcases hmax ζ ⟨hn.level ζ ν hx.1, hx.2⟩ with h | rfl
  · exact hF.follows p hpK n L hn hβ ζ ν hx.1 h
  · exact follows_of_sub hF.inj fun _ _ h ↦ h

/-- A stronger condition has a larger support. -/
theorem dom_of_le (hα : B.Index α) (h : (B.poset hα).Le q p) : dom p ⊆ dom q :=
  ((mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mp h).2.2.1

private theorem isStem_apply (ok : D.Ok N.carrier) (hα : B.Index α)
    (hq : q ∈ fsDomain N.carrier α) (hγ : γ ∈ dom q) : ∃ k, IsStem k (D.st γ (apply q γ)) := by
  obtain ⟨-, -, hs, ha⟩ := cond_spec hα hq
  exact ok.stem γ (B.index_subset hα (hs hγ)) _ (ha γ hγ).1

section Generic

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
  (hg : ∀ γ ∈ α, B.Good γ) (hK : IsGeneric (B.poset hα) K)

include ok ht hg hK

private theorem ext_of_act (hγ : γ ∈ dom p) (hq : q ∈ K) (hqp : (B.poset hα).Le q p)
    (h : Act D K γ (apply p γ)) : Ext D K γ (apply q γ) (apply p γ) :=
  (rel_of_le hα ok ht hK hg hqp hq hγ h).1

omit ok ht hg in
private theorem exists_common (hp : p ∈ K) (f : ℕ → ZFSet.{u}) (m : ℕ) (hf : ∀ i < m, f i ∈ K) :
    ∃ r ∈ K, (B.poset hα).Le r p ∧ ∀ i < m, (B.poset hα).Le r (f i) := by
  induction m with
  | zero => exact ⟨p, hp, (B.poset hα).le_refl p (hK.subset hp), by simp⟩
  | succ m ih =>
    obtain ⟨r, hr, hrp, h⟩ := ih fun i hi ↦ hf i (by omega)
    obtain ⟨s, hs, hsr, hsf⟩ := hK.directed hr (hf m (by omega))
    have ht {q : ZFSet.{u}} (h : (B.poset hα).Le r q) : (B.poset hα).Le s q :=
      (B.poset hα).le_trans hsr h
    refine ⟨s, hs, ht hrp, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    exacts [ht (h i hi), hsf]

private theorem exists_stem
    (hact : ∀ p ∈ K, ∀ n L, NormalAt D n L p → γ ∈ dom p → Act D K γ (apply p γ))
    (hp : p ∈ K) (hγ : γ ∈ dom p) {P : ℕ → ℕ → Prop} (hc : ∀ i < m, ∃ j, P i j ∧ tow D K γ i j) :
    ∃ r ∈ K, (B.poset hα).Le r p ∧ γ ∈ dom r ∧ ∀ i < m, ∃ j, P i j ∧ D.st γ (apply r γ) i j := by
  classical
  choose! j hj q hq hn hd hij using hc
  obtain ⟨r, hr, hrp, h⟩ := exists_common hα hK hp q m hq
  refine ⟨r, hr, hrp, dom_of_le hα hrp hγ, fun i hi ↦ ⟨j i, hj i hi, ?_⟩⟩
  obtain ⟨n, L, hn⟩ := hn i hi
  obtain ⟨_, _, h1, -, -⟩ := ext_of_act ok ht hα hg hK (hd i hi) hr (h i hi)
    (hact _ (hq i hi) n L hn (hd i hi))
  exact h1 _ _ (hij i hi)

private theorem fine (hγ : γ ∈ α) : Fine D K γ := by
  induction γ using ZFSet.inductionOn with
  | _ γ ih =>
  have hγ2 := B.index_subset hα hγ
  have ho := B.index_ordinal (B.index_lt hγ2)
  have hact : ∀ p ∈ K, ∀ n L, NormalAt D n L p → γ ∈ dom p → Act D K γ (apply p γ) := by
    intro p hp n L hn hd
    refine ⟨n, hn.stem γ hd, ?_⟩
    rw [hn.prom γ hd]
    exact act_of_fine ok hα (hK.subset hp) hp hn ho fun β hβ _ ↦
      ih β hβ (B.subset_of_mem hα hγ hβ)
  have hpair {i j i' j' : ℕ} (h : tow D K γ i j) (h' : tow D K γ i' j') :
      ∃ k f, IsStem k f ∧ f i j ∧ f i' j' := by
    obtain ⟨p, hp, ⟨n, L, hn⟩, hd, hij⟩ := h
    obtain ⟨p', hp', ⟨n', L', hn'⟩, hd', hij'⟩ := h'
    obtain ⟨r, hr, hrp, hrp'⟩ := hK.directed hp hp'
    obtain ⟨k, hk⟩ := isStem_apply ok hα (hK.subset hr) (dom_of_le hα hrp hd)
    obtain ⟨_, _, h1, -, -⟩ := ext_of_act ok ht hα hg hK hd hr hrp (hact p hp n L hn hd)
    obtain ⟨_, _, h2, -, -⟩ := ext_of_act ok ht hα hg hK hd' hr hrp' (hact p' hp' n' L' hn' hd')
    exact ⟨k, _, hk, h1 _ _ hij, h2 _ _ hij'⟩
  have hinj : Inj (tow D K γ) := by
    constructor
    · intro i j j' h h'
      obtain ⟨_, _, hk, h1, h2⟩ := hpair h h'
      exact hk.func h1 h2
    · intro i i' j h h'
      obtain ⟨_, _, hk, h1, h2⟩ := hpair h h'
      exact hk.inj h1 h2
  refine ⟨hact, hinj, fun p hp n L hn hd ζ ν hx hζ ↦ ?_⟩
  have hx' : ZFSet.pair ζ ν ∈ D.pr γ (apply p γ) := by
    rw [hn.prom γ hd]
    exact pair_mem_low.mpr ⟨hx, hζ⟩
  have hext {r : ZFSet.{u}} (hr : r ∈ K) (hrp : (B.poset hα).Le r p) :
      Follows n (D.st γ (apply r γ)) (tow D K ζ) (ev K ν) := by
    obtain ⟨k, hk, -, -, h3⟩ := ext_of_act ok ht hα hg hK hd hr hrp (hact p hp n L hn hd)
    exact (hn.stem γ hd).unique hk ▸ h3 ζ ν hx'
  constructor
  · intro m hm hc
    obtain ⟨r, hr, hrp, -, h⟩ := exists_stem ok ht hα hg hK hact hp hd (P := fun _ j ↦ j < m) hc
    exact (hext hr hrp).1 m hm h
  · intro i hi x j hx hj
    obtain ⟨q, hq, ⟨n', L', hn'⟩, hd', hij⟩ := hx
    obtain ⟨r, hr, hrp, hrq⟩ := hK.directed hp hq
    obtain ⟨_, _, h1, -, -⟩ := ext_of_act ok ht hα hg hK hd' hr hrq (hact q hq n' L' hn' hd')
    exact (hext hr hrp).2 i hi x j (h1 _ _ hij) hj

/-- The permutations are injective functions. -/
theorem inj_tow (hγ : γ ∈ α) : Inj (tow D K γ) := (fine ok ht hα hg hK hγ).inj

/-- From the height of a normal condition on, the permutations keep the promises of the
condition. -/
theorem NormalAt.follows (hn : NormalAt D n L p) (hp : p ∈ K) (hγ : γ ∈ dom p)
    (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ ∨ ζ = γ) :
    Follows n (tow D K γ) (tow D K ζ) (ev K ν) := by
  have h := (cond_spec hα (hK.subset hp)).2.2.1 hγ
  rcases hζ with hζ | rfl
  · exact (fine ok ht hα hg hK h).follows p hp n L hn hγ ζ ν hx hζ
  · exact follows_of_sub (inj_tow ok ht hα hg hK h) fun _ _ h ↦ h

/-- The promises of a normal condition in a generic filter can be kept at every later stage. -/
theorem NormalAt.coh (hn : NormalAt D n L p) (hp : p ∈ K) (hγ : γ.IsOrdinal) :
    Coh D K γ (low L γ) n :=
  act_of_fine ok hα (hK.subset hp) hp hn hγ fun _ _ hβ ↦
    fine ok ht hα hg hK ((cond_spec hα (hK.subset hp)).2.2.1 hβ)

/-- The values of a normal condition are conditions of the tower forcings. -/
theorem NormalAt.act (hn : NormalAt D n L p) (hp : p ∈ K) (hγ : γ ∈ dom p) :
    Act D K γ (apply p γ) :=
  (fine ok ht hα hg hK ((cond_spec hα (hK.subset hp)).2.2.1 hγ)).act p hp n L hn hγ

end Generic

end TopologyByExample.Forcing.Tower
