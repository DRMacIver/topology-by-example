/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Chain
public import TopologyByExample.Forcing.PPoint.LimitMaster
import all TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Towers of countable elementary submodels

Let `K` be a countable set. We construct a function on the ordinals of `K` below a bound, such that
each value is a countable elementary submodel containing the restriction of the function to the
smaller ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ κ X K N N' n a b η ξ : ZFSet.{u}}

/-- A tower of countable elementary submodels of `H(θ)`, indexed by the elements of `K ∩ (κ + 1)`.
The set `X` contains the parameters. -/
structure Tower (V : Set ZFSet.{u}) [TransitiveModel V] (θ κ X K n : ZFSet.{u}) : Prop where
  mem : n ∈ V
  func : IsFunction n
  dom_iff : ∀ ξ, ξ ∈ dom n ↔ ξ ∈ K ∧ ξ ∈ insert κ κ
  countable : IsCountableIn V n
  model : ∀ ξ N, ZFSet.pair ξ N ∈ n → Model V θ N
  sub : ∀ ξ N, ZFSet.pair ξ N ∈ n → X ⊆ N
  part : ∀ ξ N, ZFSet.pair ξ N ∈ n → restrict n ξ ∈ N

private theorem countable_function (hf : n ∈ V) (hfn : IsFunction n)
    (hc : IsCountableIn V (dom n)) : IsCountableIn V n := by
  refine isCountableIn_of_subset hf (prod_mem (dom_mem hf) (ran_mem hf)) (fun p hp ↦ ?_)
    (isCountableIn_prod (dom_mem hf) (ran_mem hf) hc (countable_ran_of_isFunction hf hfn hc))
  obtain ⟨x, y, rfl⟩ := hfn.1 p hp
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hp⟩, mem_ran.mpr ⟨_, hp⟩⟩

/-- **Existence of towers.** -/
theorem exists_tower (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : aleph1In V ∈ θ)
    (hκ : κ ∈ V) (hκo : κ.IsOrdinal) (hKV : K ∈ V) (hKc : IsCountableIn V K)
    (hK : K ∈ heredCardLtIn V θ) (hXV : X ∈ V) (hXc : IsCountableIn V X)
    (hX : X ⊆ heredCardLtIn V θ) : ∃ n, Tower V θ κ X K n := by
  set H := heredCardLtIn V θ with hHd
  have hH : H ∈ V := heredCardLtIn_mem hθ
  have hHt : H.IsTransitive := heredCardLtIn_isTransitive hθ hr.1
  have hw : ZFSet.omega.{u} ∈ θ := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := V) hH
  let G (_ r : ZFSet.{u}) := skolemHull H R (insert (restrict r K) X)
  have hG : ∀ x ∈ V, ∀ r ∈ V, G x r ∈ V := fun _ _ r hr ↦
    skolemHull_mem_general hH hR (insert_mem (restrict_mem hr hKV) hXV)
  have hGd : Definable3 V fun x r y ↦ y = G x r := by
    have h : Definable3 V fun s r y ↦ s = insert (restrict r K) X ∧ y = skolemHull H R s := by
      refine DefinablePred.and ?_
        ((definable2_skolemHull hH hR).reindex (fun | 0 => 0 | _ => 2))
      refine DefinablePred.of_iff ((DefinablePred.ex (P := fun ρ ↦ ρ 0 = restrict (ρ 2) K ∧
        ρ 1 = insert (ρ 0) X) ?_)) fun ρ hρ ↦ ⟨fun ⟨_, _, h₁, h₂⟩ ↦ by
          change ρ 0 = insert _ X at h₂
          change _ = restrict (ρ 1) K at h₁
          rw [h₂, h₁], fun h ↦ ⟨_, restrict_mem (hρ 1) hKV, rfl, h⟩⟩
      exact ((((pureDelta0_isRestrict 2 4 0).and (PureDelta0.isInsert 2 1 3)).toDefinablePred
        (M := V)).spec hKV |>.reindex id |>.spec hXV).of_iff fun ρ _ ↦ Iff.rfl
    refine DefinablePred.of_iff (DefinablePred.ex (h.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)))
      fun ρ hρ ↦ ⟨fun ⟨_, _, h₁, h₂⟩ ↦ ?_, fun h ↦ ⟨_, insert_mem (restrict_mem (hρ 1) hKV) hXV,
        rfl, h⟩⟩
    change ρ 2 = skolemHull H R _
    change ρ 2 = _ at h₂
    rw [h₂]
    exact congrArg _ h₁
  let g (ξ : ZFSet.{u}) := restrict (wfRecGraph G ξ) K
  have hgV {ξ} (hξ : ξ ∈ V) : g ξ ∈ V := restrict_mem (wfRecGraph_mem hG hGd hξ) hKV
  have hgm {ξ η N} : ZFSet.pair η N ∈ g ξ ↔ η ∈ ξ ∧ η ∈ K ∧ N = wfRec G η := by
    rw [mem_restrict, mem_wfRecGraph]
    constructor
    · rintro ⟨⟨y, hy, h⟩, x, hx, z, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h'
      exact ⟨hy, hx, rfl⟩
    · rintro ⟨h, h', rfl⟩
      exact ⟨⟨η, h, rfl⟩, η, h', _, rfl⟩
  have hgp {ξ p} (hp : p ∈ g ξ) : ∃ η N, p = ZFSet.pair η N := by
    obtain ⟨-, x, -, y, rfl⟩ := mem_restrict.mp hp
    exact ⟨x, y, rfl⟩
  have hgf (ξ) : IsFunction (g ξ) := ⟨fun p hp ↦ hgp hp, fun x y z hy hz ↦ by
    rw [(hgm.mp hy).2.2, (hgm.mp hz).2.2]⟩
  have hgc {ξ} (hξ : ξ ∈ V) : IsCountableIn V (g ξ) := by
    refine countable_function (hgV hξ) (hgf ξ) (isCountableIn_of_subset (dom_mem (hgV hξ)) hKV
      (fun x hx ↦ ?_) hKc)
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (hgm.mp hy).2.1
  have hrec (ξ) : wfRec G ξ = skolemHull H R (insert (g ξ) X) := wfRec_eq G ξ
  have hinH {A} (hA : A ∈ V) (hs : A ⊆ H) (hc : IsCountableIn V A) : A ∈ H :=
    mem_heredCardLtIn_of_subset hθ hr hw hA hs ⟨_, hw, hc⟩
  have hhull {ξ} (hξ : ξ ∈ V) (hg : g ξ ∈ H) : Model V θ (wfRec G ξ) ∧ X ⊆ wfRec G ξ ∧
      g ξ ∈ wfRec G ξ := by
    have hs : insert (g ξ) X ⊆ H := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hg, hX hx]
    have hsV := insert_mem (hgV hξ) hXV
    have hb := skolemHull_subset_base (R := R) hs
    rw [hrec]
    exact ⟨⟨hθ, hr, h1, skolemHull_mem_general hH hR hsV, isCountableIn_skolemHull hH hR hsV hs hWO
      (isCountableIn_insert (hgV hξ) hXV hXc), skolemHull_subset_ambient,
        fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩,
      fun x hx ↦ hb (ZFSet.mem_insert_of_mem _ hx), hb (ZFSet.mem_insert _ _)⟩
  have hgH (ξ) (hξ : ξ ∈ V) : g ξ ∈ H := by
    induction ξ using ZFSet.inductionOn with
    | _ ξ ih =>
    refine hinH (hgV hξ) (fun p hp ↦ ?_) (hgc hξ)
    obtain ⟨η, N, rfl⟩ := hgp hp
    obtain ⟨hη, hηK, rfl⟩ := hgm.mp hp
    have h := hhull (TransitiveModel.trans hξ hη) (ih η hη (TransitiveModel.trans hξ hη))
    exact pair_mem_heredCardLtIn hθ hr hw (hHt _ hK hηK)
      (hinH h.1.elem.1 h.1.elem.2.2.1 h.1.elem.2.1)
  have hsV := insert_mem hκ hκ
  refine ⟨g (insert κ κ), hgV hsV, hgf _, fun ξ ↦ ?_, hgc hsV, fun ξ N h ↦ ?_, fun ξ N h ↦ ?_,
    fun ξ N h ↦ ?_⟩
  · rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ ⟨(hgm.mp h).2.1, (hgm.mp h).1⟩, fun ⟨h, h'⟩ ↦ ⟨_, hgm.mpr ⟨h', h, rfl⟩⟩⟩
  all_goals
    obtain ⟨hξ, hξK, rfl⟩ := hgm.mp h
    have hξV := TransitiveModel.trans hsV hξ
    obtain ⟨h₁, h₂, h₃⟩ := hhull hξV (hgH ξ hξV)
  · exact h₁
  · exact h₂
  · convert h₃ using 1
    ext p
    constructor
    · intro hp
      obtain ⟨hp, x, hx, y, rfl⟩ := mem_restrict.mp hp
      obtain ⟨-, h, h'⟩ := hgm.mp hp
      exact hgm.mpr ⟨hx, h, h'⟩
    · intro hp
      obtain ⟨x, y, rfl⟩ := hgp hp
      obtain ⟨hx, h, h'⟩ := hgm.mp hp
      exact mem_restrict.mpr ⟨hgm.mpr ⟨(ZFSet.isOrdinal_succ hκo).isTransitive _ hξ hx, h, h'⟩,
        x, hx, y, rfl⟩

namespace Tower

/-- The members of the tower with index in `[b, a)`. -/
def seg (n b a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun N ↦ ∃ ξ ∈ a, b ⊆ ξ ∧ ZFSet.pair ξ N ∈ n) (ran n)

/-- The members of a segment. -/
theorem mem_seg : N ∈ seg n b a ↔ ∃ ξ ∈ a, b ⊆ ξ ∧ ZFSet.pair ξ N ∈ n := by
  rw [seg, ZFSet.mem_sep]
  exact ⟨fun h ↦ h.2, fun ⟨ξ, h, h', hN⟩ ↦ ⟨mem_ran.mpr ⟨ξ, hN⟩, ξ, h, h', hN⟩⟩

variable (h : Tower V θ κ X K n)

include h

/-- The indices of the tower. -/
theorem index (hξ : ZFSet.pair ξ N ∈ n) : ξ ∈ K ∧ ξ ∈ insert κ κ :=
  (h.dom_iff ξ).mp (mem_dom.mpr ⟨_, hξ⟩)

/-- The tower has a member for each index. -/
theorem exists_model (hξ : ξ ∈ K) (hξκ : ξ ∈ insert κ κ) : ∃ N, ZFSet.pair ξ N ∈ n :=
  mem_dom.mp ((h.dom_iff ξ).mpr ⟨hξ, hξκ⟩)

/-- Earlier pairs of the tower belong to later members. -/
theorem pair_mem_model (hη : ZFSet.pair η N' ∈ n) (hξ : ZFSet.pair ξ N ∈ n) (hηξ : η ∈ ξ) :
    ZFSet.pair η N' ∈ N := by
  have hs : restrict n ξ ⊆ n := fun p hp ↦ (mem_restrict.mp hp).1
  have hm := h.part _ _ hξ
  exact (h.model _ _ hξ).countable_subset hm (isCountableIn_of_subset
    ((h.model _ _ hξ).trans hm) h.mem hs h.countable) (mem_restrict.mpr ⟨hη, η, hηξ, _, rfl⟩)

/-- Earlier members of the tower belong to later members. -/
theorem mem_model (hη : ZFSet.pair η N' ∈ n) (hξ : ZFSet.pair ξ N ∈ n) (hηξ : η ∈ ξ) : N' ∈ N :=
  ((h.model _ _ hξ).unpair (h.pair_mem_model hη hξ hηξ)).2

/-- The members of the tower contain `K`. -/
theorem subset_model (hKc : IsCountableIn V K) (hKX : K ∈ X) (hξ : ZFSet.pair ξ N ∈ n) : K ⊆ N :=
  (h.model _ _ hξ).countable_subset (h.sub _ _ hξ hKX) hKc

/-- The indices of the tower are linearly ordered. -/
theorem trichotomy (hκ : κ.IsOrdinal) (hη : ZFSet.pair η N' ∈ n) (hξ : ZFSet.pair ξ N ∈ n) :
    η ∈ ξ ∨ η = ξ ∨ ξ ∈ η :=
  ZFSet.IsOrdinal.mem_trichotomous ((ZFSet.isOrdinal_succ hκ).mem (h.index hη).2)
    ((ZFSet.isOrdinal_succ hκ).mem (h.index hξ).2)

/-- Submodels increase along the tower. -/
theorem mono (hκ : κ.IsOrdinal) (hη : ZFSet.pair η N' ∈ n) (hξ : ZFSet.pair ξ N ∈ n)
    (hs : η ⊆ ξ) : N' ⊆ N := by
  rcases h.trichotomy hκ hη hξ with h' | rfl | h'
  · exact (h.model _ _ hξ).countable_subset (h.mem_model hη hξ h') (h.model _ _ hη).elem.2.1
  · rw [h.func.2 _ _ _ hη hξ]
  · exact (ZFSet.mem_irrefl _ (hs h')).elim

/-- **Segments of the tower are chains.** -/
theorem isChain (hκ : κ.IsOrdinal) (hKc : IsCountableIn V K) (hKX : K ∈ X) (hb : b ∈ K)
    (ha : a ∈ insert κ κ) (haV : a ∈ V) : IsChain V θ (seg n b a) := by
  have hbV : b ∈ V → seg n b a ∈ V := fun hb ↦ sep_mem_of_definable (((PureDelta0.bex 1
    ((PureDelta0.subset 3 0).and (PureDelta0.pair_mem 0 1 4))).toDefinable1 (M := V) [a, b, n]
      (by simp [haV, hb, h.mem])).of_iff fun _ _ ↦ Iff.rfl) (ran_mem h.mem)
  by_cases hne : ∃ N, N ∈ seg n b a
  swap
  · have he : seg n b a = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ hne ⟨x, hx⟩
    rw [he]
    exact ⟨empty_mem V, isCountableIn_empty, fun N h ↦ (ZFSet.notMem_empty _ h).elim,
      fun N h ↦ (ZFSet.notMem_empty _ h).elim, fun N h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨N₀, hN₀⟩ := hne
  obtain ⟨ξ₀, -, -, h₀⟩ := mem_seg.mp hN₀
  have hTV := hbV ((h.model _ _ h₀).trans (h.subset_model hKc hKX h₀ hb))
  have hdc : IsCountableIn V (dom n) := by
    refine isCountableIn_of_subset (dom_mem h.mem) ((h.model _ _ h₀).trans (h.sub _ _ h₀ hKX))
      (fun x hx ↦ ((h.dom_iff x).mp hx).1) hKc
  refine ⟨hTV, isCountableIn_of_subset hTV (ran_mem h.mem) ZFSet.sep_subset
    (countable_ran_of_isFunction h.mem h.func hdc), fun N hN ↦ ?_, fun N hN K' hK' ↦ ?_,
      fun N hN ↦ ?_⟩
  · obtain ⟨ξ, -, -, hξ⟩ := mem_seg.mp hN
    exact h.model _ _ hξ
  · obtain ⟨ξ, -, -, hξ⟩ := mem_seg.mp hN
    obtain ⟨η, -, -, hη⟩ := mem_seg.mp hK'
    rcases h.trichotomy hκ hξ hη with h' | rfl | h'
    exacts [.inl (h.mem_model hξ hη h'), .inr (.inl (h.func.2 _ _ _ hξ hη)),
      .inr (.inr (h.mem_model hη hξ h'))]
  · obtain ⟨ξ, hξa, hbξ, hξ⟩ := mem_seg.mp hN
    have hm := h.model _ _ hξ
    have hU := hm.sUnion_mem (hm.sUnion_mem (h.part _ _ hξ))
    have hs := hm.sep hU ((PureDelta0.bex_pair_mem 2 ((PureDelta0.eq 0 2).and
      (PureDelta0.subset 3 1)))) [b, restrict n ξ]
        (by simp [h.subset_model hKc hKX hξ hb, h.part _ _ hξ]) fun _ _ ↦ Iff.rfl
    convert hs using 1
    ext L
    rw [ZFSet.mem_inter, ZFSet.mem_sep, mem_seg]
    constructor
    · rintro ⟨⟨η, hηa, hbη, hη⟩, hLN⟩
      have hηξ : η ∈ ξ := by
        rcases h.trichotomy hκ hη hξ with h' | rfl | h'
        · exact h'
        · rw [h.func.2 _ _ _ hη hξ] at hLN
          exact (ZFSet.mem_irrefl _ hLN).elim
        · exact (ZFSet.mem_asymm hLN (h.mem_model hξ hη h')).elim
      have hp : ZFSet.pair η L ∈ restrict n ξ := mem_restrict.mpr ⟨hη, η, hηξ, _, rfl⟩
      exact ⟨ZFSet.mem_sUnion.mpr ⟨{η, L}, ZFSet.mem_sUnion.mpr ⟨_, hp, ZFSet.mem_pair.mpr
        (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩, η, L, hp, rfl, hbη⟩
    · rintro ⟨-, η, L', hp, h₁, h₂⟩
      obtain rfl : L' = L := h₁
      obtain ⟨hη, x, hx, y, he⟩ := mem_restrict.mp hp
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      have hηa : η ∈ a :=
        ((ZFSet.isOrdinal_succ hκ).mem ha).isTransitive _ hξa hx
      exact ⟨⟨η, hηa, h₂, hη⟩, h.mem_model hη hξ hx⟩

end Tower

end TopologyByExample.Forcing.NoNewReals
