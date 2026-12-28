/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceGeneric
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.Names.Valuation
import TopologyByExample.Forcing.Poset.Generic

/-!
# The properties of the generic sets

Let `P` be a set of conditions in a model `M` that approximate sets of points of an ordinal `κ`. In
the generic extension the generic sets have the properties `GoodIn`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing TransitiveModel PureDelta0

/-- The filter `G` is generic over `M` for the conditions `P`, the set `H` codes the generic sets
and `N` is the extension. -/
structure Gen (M N : Set ZFSet.{0}) (κ P L T H : ZFSet.{0}) (G : Set ZFSet.{0}) : Prop where
  /-- The ordinal is in the ground model. -/
  κM : κ ∈ M
  /-- The set of conditions is in the ground model. -/
  PM : P ∈ M
  /-- The order is in the ground model. -/
  LM : L ∈ M
  /-- The relation is in the ground model. -/
  TM : T ∈ M
  /-- The conditions approximate the sets. -/
  frame : FrameIn M ∅ ZFSet.omega κ P L T
  /-- The ground model is contained in the extension. -/
  le : M ⊆ N
  /-- The filter is not empty. -/
  ne : G.Nonempty
  /-- The filter consists of conditions. -/
  sub : ∀ p ∈ G, p ∈ P
  /-- The filter is directed. -/
  dir : ∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L
  /-- The filter meets the definable sets that are dense below one of its elements. -/
  dense : ∀ Θ : ZFSet.{0} → Prop, Definable1 M Θ → ∀ q ∈ G,
    (∀ r ∈ P, ZFSet.pair r q ∈ L → ∃ s ∈ P, ZFSet.pair s r ∈ L ∧ Θ s) →
      ∃ s ∈ G, Θ s ∧ ZFSet.pair s q ∈ L
  /-- The generic sets are given by the conditions in the filter. -/
  mem : ∀ α ∈ κ, ∀ n ∈ ZFSet.omega, ∀ x ∈ κ, InH H α n x ↔ ∃ p ∈ G, In₄ T p α n x
  /-- Every set of the extension has a name. -/
  name : ∀ g ∈ N, ∀ A ∈ M, ∃ R ∈ M, Closed M P L R ∧ ∀ x ∈ A, x ∈ g ↔ ∃ p ∈ G, ZFSet.pair p x ∈ R

namespace Gen

variable {M N : Set ZFSet.{0}} [TransitiveModel M] {κ P L T H : ZFSet.{0}}
  {G : Set ZFSet.{0}} (h : Gen M N κ P L T H G)

include h

omit [TransitiveModel M] in
theorem down {ι y : ZFSet.{0}} (hι : ι ∈ κ) (hy : y ∈ ι) : y ∈ κ :=
  h.frame.1.1.isTransitive.mem_trans hy hι

omit [TransitiveModel M] in
theorem mono {p q α n x : ZFSet.{0}} (hp : p ∈ G) (hq : q ∈ P) (hqp : ZFSet.pair q p ∈ L)
    (hα : α ∈ κ) (hn : n ∈ ZFSet.omega) (hx : x ∈ κ) (ht : In₄ T p α n x) : In₄ T q α n x :=
  h.frame.2.2.1 p (h.sub p hp) q hq hqp α hα n hn x hx ht

omit [TransitiveModel M] in
theorem leTrans {p q r : ZFSet.{0}} (hp : p ∈ P) (hq : q ∈ P) (hr : r ∈ P)
    (hpq : ZFSet.pair p q ∈ L) (hqr : ZFSet.pair q r ∈ L) : ZFSet.pair p r ∈ L :=
  h.frame.2.1.2.2.1 p hp q hq r hr hpq hqr

omit [TransitiveModel M] in
theorem notInH {q α n x : ZFSet.{0}} (hq : q ∈ G) (hα : α ∈ κ) (hn : n ∈ ZFSet.omega) (hx : x ∈ κ)
    (hno : ∀ t ∈ P, ZFSet.pair t q ∈ L → ¬In₄ T t α n x) : ¬InH H α n x := by
  rw [h.mem α hα n hn x hx]
  rintro ⟨p, hp, ht⟩
  obtain ⟨r, hr, hrp, hrq⟩ := h.dir p hp q hq
  exact hno r (h.sub r hr) hrq (h.mono hp (h.sub r hr) hrp hα hn hx ht)

omit [TransitiveModel M] in
theorem notName {R q x : ZFSet.{0}} (hR : Closed M P L R) (hq : q ∈ G) (hx : x ∈ M)
    (hno : ∀ t ∈ P, ZFSet.pair t q ∈ L → ZFSet.pair t x ∉ R) : ¬∃ p ∈ G, ZFSet.pair p x ∈ R := by
  rintro ⟨p, hp, ht⟩
  obtain ⟨r, hr, hrp, hrq⟩ := h.dir p hp q hq
  exact hno r (h.sub r hr) hrq (hR p (h.sub p hp) r (h.sub r hr) hrp x hx ht)

omit [TransitiveModel M] in
theorem covH {k e α r x : ZFSet.{0}} (hα : α ∈ κ)
    (hx : x ∈ κ) (hr : r ∈ G) (hc : Cov ∅ k α T e r x) : CovH ∅ k α H e x := by
  obtain ⟨j, hj, a, ha, hja, ht⟩ := hc
  exact ⟨j, hj, a, ha, hja, (h.mem a (h.down hα ha) ∅ ZFSet.omega_zero x hx).mpr ⟨r, hr, ht⟩⟩

theorem uncH : UncH N ZFSet.omega κ := by
  obtain ⟨ι, hι, hu⟩ := h.frame.2.2.2.2.2.2.2.2
  refine ⟨ι, hι, fun f hf hs ↦ ?_⟩
  have hιM := trans h.κM hι
  obtain ⟨R, hR, hcl, hn⟩ := h.name f hf (ZFSet.prod ZFSet.omega κ) (prod_mem omega_mem h.κM)
  have hn' {n y : ZFSet.{0}} (hn₁ : n ∈ ZFSet.omega) (hy : y ∈ κ) :=
    hn _ (ZFSet.pair_mem_prod.mpr ⟨hn₁, hy⟩)
  obtain ⟨p, hp⟩ := h.ne
  obtain ⟨q, hq, hΘ, -⟩ := h.dense (UncAt ZFSet.omega κ P L ι R)
    (uncAt_def.toDefinable1 [∅, R, ι, T, L, P, κ, ZFSet.omega, ∅]
      (by simp [hR, hιM, h.κM, h.PM, h.LM, h.TM, omega_mem, empty_mem])) p hp
      fun r hr _ ↦ hu R hR hcl r hr
  rcases hΘ with ⟨n, hn₁, y, hy, x, hx, hne, h₁, h₂⟩ | ⟨y, hy, hno⟩
  · exact (hne (hs n hn₁ y hy x hx ((hn' hn₁ hy).mpr ⟨q, hq, h₁⟩)
      ((hn' hn₁ hx).mpr ⟨q, hq, h₂⟩))).elim
  · refine ⟨y, hy, fun n hn₁ hm ↦ ?_⟩
    have hyκ := h.down hι hy
    exact h.notName hcl hq (pair_mem (trans omega_mem hn₁) (trans h.κM hyκ)) (hno n hn₁)
      ((hn' hn₁ hyκ).mp hm)

theorem lowH : LowH ∅ ZFSet.omega κ H := by
  refine fun α hα n hn ↦ ⟨?_, fun x hx hx' ↦ ?_⟩
  · obtain ⟨p, hp⟩ := h.ne
    have hd : Definable1 M fun q ↦ In₄ T q α n α :=
      (mem₄ 0 1 2 1 3).toDefinable1 [α, n, T]
        (by simp [trans h.κM hα, trans omega_mem hn, h.TM])
    obtain ⟨q, hq, hΘ, -⟩ := h.dense _ hd p hp fun r hr _ ↦ h.frame.2.2.2.2.1 r hr α hα n hn
    exact (h.mem α hα n hn α hα).mpr ⟨q, hq, hΘ⟩
  · obtain ⟨p, hp, ht⟩ := (h.mem α hα n hn x hx).mp hx'
    obtain ⟨h₁, h₂⟩ := h.frame.2.2.2.1 p (h.sub p hp) α hα n hn x hx ht
    exact ⟨h₁, (h.mem α hα ∅ ZFSet.omega_zero x hx).mpr ⟨p, hp, h₂⟩⟩

theorem finH : FinH N ∅ ZFSet.omega κ H := by
  intro β hβ α hαβ n hn
  have hα := h.down hβ hαβ
  have hαM := trans h.κM hα
  have hβM := trans h.κM hβ
  have hnM : n ∈ M := trans omega_mem hn
  obtain ⟨p, hp⟩ := h.ne
  have hd : Definable1 M (FinAt M ∅ ZFSet.omega κ P L T β α n) :=
    finAt_def.toDefinable1 [n, α, β, ∅, T, L, P, κ, ZFSet.omega, ∅]
      (by simp [hnM, hαM, hβM, h.κM, h.PM, h.LM, h.TM, omega_mem, empty_mem])
  obtain ⟨q, hq, ⟨k, hk, e, he, hs, hΘ⟩, -⟩ := h.dense _ hd p hp
    fun r hr _ ↦ h.frame.2.2.2.2.2.1 r hr β hβ α hαβ n hn
  have hkM : k ∈ M := trans omega_mem hk
  refine ⟨k, hk, e, h.le he, hs, ?_⟩
  rcases hΘ with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · refine Or.inl ⟨(h.mem β hβ n hn α hα).mpr ⟨q, hq, h₁⟩, fun x hx hx' ↦ ?_⟩
    obtain ⟨p, hp, ht⟩ := (h.mem α hα ∅ ZFSet.omega_zero x hx).mp hx'
    obtain ⟨r, hr, hrp, hrq⟩ := h.dir p hp q hq
    have hd : Definable1 M fun s ↦ In₄ T s β n x ∨ Cov ∅ k α T e s x :=
      ((mem₄ 0 3 2 1 5).or (bex 7 (bex 7 ((pair_mem 1 0 6).and (mem₄ 2 0 11 3 7))))).toDefinable1
        [x, n, β, e, T, α, k, κ, ∅]
        (by simp [hnM, hαM, hβM, h.κM, h.TM, hkM, he, trans h.κM hx, empty_mem])
    obtain ⟨s, hs, hΘ, -⟩ := h.dense _ hd r hr fun r' hr' hle ↦ h₂ r' hr' x hx
      (h.leTrans hr' (h.sub r hr) (h.sub q hq) hle hrq)
      (h.mono hr hr' hle hα ZFSet.omega_zero hx
        (h.mono hp (h.sub r hr) hrp hα ZFSet.omega_zero hx ht))
    exact hΘ.imp (fun ht ↦ (h.mem β hβ n hn x hx).mpr ⟨s, hs, ht⟩) (h.covH hα hx hs)
  · refine Or.inr ⟨h.notInH hq hβ hn hα h₁, fun x hx hx' hx'' ↦ ?_⟩
    obtain ⟨p, hp, ht⟩ := (h.mem α hα ∅ ZFSet.omega_zero x hx).mp hx'
    obtain ⟨p', hp', ht'⟩ := (h.mem β hβ n hn x hx).mp hx''
    obtain ⟨r₀, hr₀, hrp, hrq⟩ := h.dir p hp q hq
    obtain ⟨r, hr, hr₁, hr₂⟩ := h.dir r₀ hr₀ p' hp'
    have hd : Definable1 M (Cov ∅ k α T e · x) :=
      (bex 5 (bex 5 ((pair_mem 1 0 4).and (mem₄ 2 0 8 3 5)))).toDefinable1 [x, e, T, α, k, ∅]
        (by simp [hαM, h.TM, hkM, he, trans h.κM hx, empty_mem])
    obtain ⟨s, hs, hΘ, -⟩ := h.dense _ hd r hr fun r' hr' hle ↦ by
      have hle₀ := h.leTrans hr' (h.sub r hr) (h.sub r₀ hr₀) hle hr₁
      exact h₂ r' hr' x hx (h.leTrans hr' (h.sub r₀ hr₀) (h.sub q hq) hle₀ hrq)
        (h.mono hr₀ hr' hle₀ hα ZFSet.omega_zero hx
          (h.mono hp (h.sub r₀ hr₀) hrp hα ZFSet.omega_zero hx ht))
        (h.mono hr hr' hle hβ hn hx (h.mono hp' (h.sub r hr) hr₂ hβ hn hx ht'))
    exact h.covH hα hx hs hΘ

theorem baseH : BaseH N ∅ ZFSet.omega κ H := by
  intro α hα g hg
  have hαM := trans h.κM hα
  obtain ⟨R, hR, hcl, hn⟩ := h.name g hg ZFSet.omega omega_mem
  obtain ⟨p, hp⟩ := h.ne
  have hd : Definable1 M (BaseAt M ∅ ZFSet.omega κ P L T α R) :=
    baseAt_def.toDefinable1 [R, α, ∅, T, L, P, κ, ZFSet.omega, ∅]
      (by simp [hR, hαM, h.κM, h.PM, h.LM, h.TM, omega_mem, empty_mem])
  obtain ⟨q, hq, ⟨e, he, hs, hΘ⟩, -⟩ := h.dense _ hd p hp
    fun r hr _ ↦ h.frame.2.2.2.2.2.2.1 r hr α hα R hR
  refine ⟨e, h.le he, hs, fun γ hγ ↦ ?_⟩
  have hγκ := h.down hα hγ
  have hd : Definable1 M (Cut ∅ ZFSet.omega P L T α R e γ) :=
    ((bex 8 (bex 5 ((pair_mem 1 0 4).and (mem₄ 2 0 11 3 7)))).or
      ((ball 7 ((pair_mem 0 1 7).imp (mem₄ 0 5 10 2 6).not)).or
        ((bex 8 ((pair_mem 1 0 4).and (ball 8 ((pair_mem 0 2 8).imp (mem₄ 0 6 1 3 7).not)))).or
          (bex 8 ((ball 8 ((pair_mem 0 2 8).imp (pair_mem 0 1 5).not)).and
            (mem₄ 1 5 0 2 6)))))).toDefinable1 [γ, e, R, α, T, L, P, ZFSet.omega, ∅]
      (by simp [hR, hαM, h.PM, h.LM, h.TM, he, trans h.κM hγκ, omega_mem, empty_mem])
  obtain ⟨s, hs, hΘ, -⟩ := h.dense _ hd q hq fun r hr hle ↦ hΘ r hr γ hγ hle
  rcases hΘ with h₁ | h₁ | ⟨n, hn₁, hr, h₁⟩ | ⟨n, hn₁, hr, h₁⟩
  · exact .inl (h.covH hα hγκ hs h₁)
  · exact .inr (.inl (h.notInH hs hα ZFSet.omega_zero hγκ h₁))
  · exact .inr (.inr (.inl ⟨n, hn₁, (hn n hn₁).mpr ⟨s, hs, hr⟩, h.notInH hs hα hn₁ hγκ h₁⟩))
  · exact .inr (.inr (.inr ⟨n, hn₁,
      fun hm ↦ h.notName hcl hs (trans omega_mem hn₁) hr ((hn n hn₁).mp hm),
      (h.mem α hα n hn₁ γ hγκ).mpr ⟨s, hs, h₁⟩⟩))

theorem reachH : ReachH N ∅ κ H := by
  intro ι hι g hg htot
  have hιM := trans h.κM hι
  obtain ⟨R, hR, hcl, hn⟩ := h.name g hg (ZFSet.prod κ κ) (prod_mem h.κM h.κM)
  have hn' {ζ y : ZFSet.{0}} (hζ : ζ ∈ ι) (hy : y ∈ κ) :=
    hn _ (ZFSet.pair_mem_prod.mpr ⟨h.down hι hζ, hy⟩)
  obtain ⟨p, hp⟩ := h.ne
  have hd : Definable1 M (UnbAt ∅ κ P L T ι R) :=
    unbAt_def.toDefinable1 [∅, R, ι, T, L, P, κ, ZFSet.omega, ∅]
      (by simp [hR, hιM, h.κM, h.PM, h.LM, h.TM, omega_mem, empty_mem])
  obtain ⟨q, hq, hΘ, -⟩ := h.dense _ hd p hp
    fun r hr _ ↦ h.frame.2.2.2.2.2.2.2.1 ι hι R hR hcl r hr
  rcases hΘ with ⟨β, hβ, h₁⟩ | ⟨ζ, hζ, h₁⟩
  · refine ⟨β, hβ, fun ζ hζ ↦ ?_⟩
    have hd : Definable1 M (Late ∅ κ T ι R β ζ) :=
      (bex 4 ((PureDelta0.mem 0 2).not.and
        (bex 7 ((mem₃ 2 1 0 5).and (mem₄ 2 4 9 0 7))))).toDefinable1 [ζ, β, R, ι, T, κ, ∅]
        (by simp [hR, hιM, h.κM, h.TM, trans h.κM hβ, trans hιM hζ, empty_mem])
    obtain ⟨s, hs, ⟨ξ, hξ, hξζ, α, hα, h₂, h₃⟩, -⟩ := h.dense _ hd q hq
      fun r hr hle ↦ h₁ r hr ζ hζ hle
    exact ⟨ξ, hξ, hξζ, α, hα, (hn' hξ hα).mpr ⟨s, hs, h₂⟩,
      (h.mem β hβ ∅ ZFSet.omega_zero α hα).mpr ⟨s, hs, h₃⟩⟩
  · obtain ⟨α, hα, hm⟩ := htot ζ hζ
    exact (h.notName hcl hq (pair_mem (trans hιM hζ) (trans h.κM hα))
      (fun t ht hle ↦ h₁ ζ hζ (ZFSet.mem_irrefl ζ) t ht α hα hle) ((hn' hζ hα).mp hm)).elim

end Gen

/-- If a countable transitive model has an approximation, then an extension of the model has the
sets that are approximated. -/
theorem exists_hasGood {M : CTM.{0}} (h : HasFrame M.carrier) : ∃ N : CTM.{0},
    HasGood N.carrier := by
  obtain ⟨_, -, rfl, _, -, rfl, κ, hκ, P, hP, L, hL, T, hT, h⟩ := h
  let Q := framePoset hP hL h.2.1
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  have hle : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  let H := genericSets κ T (genericSet Q G)
  have hH : H ∈ (M.extend Q hG).carrier :=
    genericSets_mem (hle hκ) (hle hT) (genericSet_mem_genericExtension Q hG.toIsFilter)
  have hgen : Gen M.carrier (M.extend Q hG).carrier κ P L T H G :=
    ⟨hκ, hP, hL, hT, h, hle, ⟨_, hG.one_mem⟩, fun p hp ↦ hG.subset hp,
      fun p hp q hq ↦ hG.directed hp hq,
      fun Θ hΘ q hq hd ↦ hG.meets_definable_denseBelow hq hΘ hd,
      fun α hα n hn x hx ↦ by simp only [H, inH_genericSets hα hn hx, mem_genericSet hG.subset],
      fun g hg A hA ↦ exists_relation M Q hG hg hA⟩
  exact ⟨M.extend Q hG, ∅, empty_mem _, rfl, _, omega_mem, rfl, κ, hle hκ, H, hH, h.1, hgen.uncH,
    hgen.lowH, hgen.finH, hgen.baseH, hgen.reachH⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
