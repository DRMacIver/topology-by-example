/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyReals
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.FiniteMaps

/-!
# The product of the factors under a renaming of the labels

Two models with the same reals have the same conditions and the same order for a factor given by
one family of closed sets. Hence the finite support products over all labels correspond to each
other if the families at corresponding labels are equal. If the codes of the conditions are
decoded compatibly, then the orders on the codes correspond as well.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel Forcing.OpenSplit SplitModel

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {I I' T T' Y Y' X p p' q q' x y a E : ZFSet.{u}} {g : Equiv.Perm ZFSet.{u}}

namespace SameReals

/-- The conditions of a factor agree. -/
theorem conditions_eq (h : SameReals N N') (hX : X ∈ N) (hX' : X ∈ N') :
    Factor.conditions N X = Factor.conditions N' X := by
  have hA : sepA N = sepA N' := ZFSet.ext fun z ↦ by
    unfold sepA
    rw [mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem),
      mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)]
  have hB : sepB N X = sepB N' X := ZFSet.ext fun z ↦ by
    unfold sepB
    rw [mem_finSubsetsIn_iff (prod_mem omega_mem hX),
      mem_finSubsetsIn_iff (prod_mem omega_mem hX')]
  ext z
  unfold Factor.conditions Factor.Valid
  rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep, hA, hB, h.reals]

/-- The order of a factor agrees. -/
theorem factor_le_iff (h : SameReals N N') (hX : X ∈ N) (hX' : X ∈ N')
    (hx : x ∈ Factor.conditions N X) (hy : y ∈ Factor.conditions N X) :
    (Factor.poset hX').Le x y ↔ (Factor.poset hX).Le x y := by
  obtain ⟨a, -, E, -, rfl, -⟩ := ZFSet.mem_pairSep.1 hx
  obtain ⟨b, -, D, -, rfl, -⟩ := ZFSet.mem_pairSep.1 hy
  rw [Factor.le_iff, Factor.le_iff, h.conditions_eq hX hX', h.reals]

end SameReals

/-- The partial function q arises from p by renaming the members of the domain. -/
def Relabel (g : Equiv.Perm ZFSet.{u}) (p q : ZFSet.{u}) : Prop :=
  ∀ t, t ∈ q ↔ ∃ a v, ZFSet.pair a v ∈ p ∧ t = ZFSet.pair (g a) v

namespace Relabel

theorem pair_mem (h : Relabel g p p') : ZFSet.pair (g a) x ∈ p' ↔ ZFSet.pair a x ∈ p := by
  rw [h]
  constructor
  · rintro ⟨b, v, hv, he⟩
    obtain ⟨hab, rfl⟩ := ZFSet.pair_inj.1 he
    exact g.injective hab ▸ hv
  · exact fun hx ↦ ⟨a, x, hx, rfl⟩

theorem mem_dom_iff (h : Relabel g p p') : g a ∈ dom p' ↔ a ∈ dom p := by
  rw [mem_dom, mem_dom]
  exact exists_congr fun _ ↦ h.pair_mem

theorem isFunction (h : Relabel g p p') (hp : IsFunction p) : IsFunction p' := by
  refine ⟨fun t ht ↦ ?_, fun b x y hx hy ↦ ?_⟩
  · obtain ⟨a, v, -, rfl⟩ := (h t).1 ht
    exact ⟨_, v, rfl⟩
  · obtain ⟨a, rfl⟩ := g.surjective b
    exact hp.2 a x y (h.pair_mem.1 hx) (h.pair_mem.1 hy)

theorem apply_eq (h : Relabel g p p') (hp : IsFunction p) (ha : a ∈ dom p) :
    apply p' (g a) = apply p a :=
  apply_eq_of_mem (h.isFunction hp) (h.pair_mem.2 (pair_apply_mem hp ha))

variable {hI : I ∈ N} {hT : T ∈ N} {hf : ZFSet.IsFunc I Y T}
  {hI' : I' ∈ N'} {hT' : T' ∈ N'} {hf' : ZFSet.IsFunc I' Y' T'}

/-- Renaming the labels gives conditions of the corresponding product. -/
theorem mem_product (h : SameReals N N') (hg : ∀ a, g a ∈ I' ↔ a ∈ I)
    (hTT : ∀ a ∈ I, apply T' (g a) = apply T a) (hp : Relabel g p p')
    (hpP : p ∈ (Factor.array hI hT hf).product.P) :
    p' ∈ (Factor.array hI' hT' hf').product.P := by
  let A := Factor.array hI hT hf
  let A' := Factor.array hI' hT' hf'
  have hfun := A.isFunction hpP
  have hval (b) (hb : b ∈ dom p') : b ∈ A'.I ∧ apply p' b ∈ (A'.part b).P := by
    obtain ⟨a, rfl⟩ := g.surjective b
    have ha := hp.mem_dom_iff.1 hb
    obtain ⟨haI, hv⟩ := A.at_label hpP ha
    refine ⟨(hg a).2 haI, ?_⟩
    rw [hp.apply_eq hfun ha]
    change apply p a ∈ Factor.conditions N' (apply T' (g a))
    have hX' := Factor.entry_mem hT' (g a)
    rw [hTT a haI] at hX' ⊢
    rw [← h.conditions_eq (Factor.entry_mem hT a) hX']
    exact hv
  have hsub : p' ⊆ ZFSet.prod A'.I A'.B := by
    intro t ht
    obtain ⟨a, v, hav, rfl⟩ := (hp t).1 ht
    have hd : g a ∈ dom p' := mem_dom.2 ⟨v, ht⟩
    obtain ⟨hI'', hv⟩ := hval _ hd
    rw [apply_eq_of_mem (hp.isFunction hfun) ht] at hv
    exact ZFSet.pair_mem_prod.2 ⟨hI'', A'.bounded _ hI'' hv⟩
  have hfin : {t | t ∈ p'}.Finite := by
    refine ((A.finite hpP).image fun a ↦ ZFSet.pair (g a) (apply p a)).subset fun t ht ↦ ?_
    obtain ⟨a, v, hav, rfl⟩ := (hp t).1 ht
    exact ⟨a, mem_dom.2 ⟨v, hav⟩, congrArg (ZFSet.pair (g a)) (apply_eq_of_mem hfun hav)⟩
  exact A'.mem_iff.2 ⟨(mem_finPartialFunsIn_iff A'.memI A'.memB).2
    ⟨(mem_finSubsetsIn_iff (prod_mem A'.memI A'.memB)).2 ⟨hsub, hfin⟩, hp.isFunction hfun⟩, hval⟩

/-- Renaming the labels preserves the order of the product. -/
theorem product_le_iff (h : SameReals N N') (hg : ∀ a, g a ∈ I' ↔ a ∈ I)
    (hTT : ∀ a ∈ I, apply T' (g a) = apply T a) (hp : Relabel g p p') (hq : Relabel g q q')
    (hpP : p ∈ (Factor.array hI hT hf).product.P) (hqP : q ∈ (Factor.array hI hT hf).product.P) :
    (Factor.array hI' hT' hf').product.Le p' q' ↔ (Factor.array hI hT hf).product.Le p q := by
  let A := Factor.array hI hT hf
  have hfp := A.isFunction hpP
  have hfq := A.isFunction hqP
  rw [Factors.le_iff, Factors.le_iff, and_iff_right hpP, and_iff_right hqP,
    and_iff_right (mem_product (hI' := hI') (hT' := hT') (hf' := hf') h hg hTT hp hpP),
    and_iff_right (mem_product (hI' := hI') (hT' := hT') (hf' := hf') h hg hTT hq hqP)]
  have key (a) (ha : a ∈ dom q) (hap : a ∈ dom p) (haI : a ∈ I) :
      (Factor.poset (Factor.entry_mem hT' (g a))).Le (apply p' (g a)) (apply q' (g a)) ↔
        (Factor.poset (Factor.entry_mem hT a)).Le (apply p a) (apply q a) := by
    rw [hp.apply_eq hfp hap, hq.apply_eq hfq ha]
    have hX' := Factor.entry_mem hT' (g a)
    have hle := h.factor_le_iff (Factor.entry_mem hT a) (hTT a haI ▸ hX')
      (A.at_label hpP hap).2 (A.at_label hqP ha).2
    rw [← hle]
    have hgen {Z Z' : ZFSet.{u}} (hZ : Z ∈ N') (hZ' : Z' ∈ N') (he : Z = Z') {x y : ZFSet.{u}} :
        (Factor.poset hZ).Le x y ↔ (Factor.poset hZ').Le x y := by
      subst he
      rfl
    exact hgen _ _ (hTT a haI)
  constructor
  · intro hs a ha
    obtain ⟨h₁, h₂, h₃⟩ := hs (g a) (hq.mem_dom_iff.2 ha)
    have hap := hp.mem_dom_iff.1 h₁
    have haI := (hg a).1 h₂
    exact ⟨hap, haI, (key a ha hap haI).1 h₃⟩
  · intro hs b hb
    obtain ⟨a, rfl⟩ := g.surjective b
    have ha := hq.mem_dom_iff.1 hb
    obtain ⟨hap, haI, h₃⟩ := hs a ha
    exact ⟨hp.mem_dom_iff.2 hap, (hg a).2 haI, (key a ha hap haI).2 h₃⟩

/-- If codes are decoded compatibly with a renaming of the labels, then the orders on the codes
correspond to each other. -/
theorem presentation_iff {W R R' : ZFSet.{u}} {m : ZFSet.{u} → ZFSet.{u}} (h : SameReals N N')
    (hg : ∀ a, g a ∈ I' ↔ a ∈ I) (hTT : ∀ a ∈ I, apply T' (g a) = apply T a)
    (B : Book.Presentation N W R) (B' : Book.Presentation N' W R')
    (hB : B.Q = (Factor.array hI hT hf).product) (hB' : B'.Q = (Factor.array hI' hT' hf').product)
    (hm : ∀ ξ ∈ W, m ξ ∈ W) (hdec : ∀ ξ ∈ W, Relabel g (apply B.π ξ) (apply B'.π (m ξ)))
    (hx : x ∈ W) (hy : y ∈ W) :
    ZFSet.pair (m x) (m y) ∈ R' ↔ ZFSet.pair x y ∈ R := by
  have hxP := apply_mem_codomain B.func hx
  have hyP := apply_mem_codomain B.func hy
  rw [B.order x hx y hy, B'.order _ (hm x hx) _ (hm y hy), hB, hB']
  rw [hB] at hxP hyP
  exact product_le_iff h hg hTT (hdec x hx) (hdec y hy) hxP hyP

end Relabel

section Model

open TraceFamily

variable {M : CTM.{u}} {D : Memory M.carrier} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {C C' T T' Y Y' W R R' X x y : ZFSet.{u}}

/-- Consider the product of all factors given by the colours, in the extension by a generic
filter and in the extension by its image under an automorphism of the memory. If the codes are
decoded compatibly with the renaming of the labels, then the action on the codes carries one
order to the other. -/
theorem Supported.order_image (S : Supported D P) (e : Memory.Aut D) (hc : HasCCC M.carrier P)
    (hG : IsGeneric P G) (hG' : IsGeneric P ((S.act e).fn '' G))
    {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hN : N = (M.extend P hG).carrier) (hN' : N' = (M.extend P hG').carrier)
    (hC : C ∈ N) (hC' : C' ∈ N') (hcol : S.IsColoring X G (cantorRealsIn N) C)
    (hcol' : S.IsColoring X ((S.act e).fn '' G) (cantorRealsIn N') C')
    {hL : D.L ∈ N} {hT : T ∈ N} {hf : ZFSet.IsFunc D.L Y T}
    {hL' : D.L ∈ N'} {hT' : T' ∈ N'} {hf' : ZFSet.IsFunc D.L Y' T'}
    (htab : ∀ a ∈ D.L, apply T a = family N (cantorRealsIn N) (allowed N (cantorRealsIn N) C a))
    (htab' : ∀ a ∈ D.L,
      apply T' a = family N' (cantorRealsIn N') (allowed N' (cantorRealsIn N') C' a))
    (B : Book.Presentation N W R) (B' : Book.Presentation N' W R')
    (hB : B.Q = (Factor.array hL hT hf).product)
    (hB' : B'.Q = (Factor.array hL' hT' hf').product)
    {m : ZFSet.{u} → ZFSet.{u}} (hm : ∀ ξ ∈ W, m ξ ∈ W)
    (hdec : ∀ ξ ∈ W, Relabel e.b (apply B.π ξ) (apply B'.π (m ξ))) (hx : x ∈ W) (hy : y ∈ W) :
    ZFSet.pair (m x) (m y) ∈ R' ↔ ZFSet.pair x y ∈ R := by
  have h : SameReals N N' := by
    rw [hN, hN']
    exact (S.act e).sameReals hc hG hG'
  refine Relabel.presentation_iff h e.b_mem (fun a ha ↦ ?_) B B' hB hB' hm hdec hx hy
  rw [htab a ha, htab' _ ((e.b_mem a).2 ha)]
  exact S.family_image e hc hG hG' ha hN hN' hC hC' hcol hcol'

end Model

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
