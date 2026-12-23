/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Cohen
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Hechler forcing as an iterand

A condition of Hechler forcing is a pair of a finite sequence `s` of natural numbers and a function
`φ` which assigns a natural number to each finite sequence. Code the pairs of a finite sequence and
a natural number by natural numbers. We use the union of `s` and the set of all codes of pairs
`(u, l)` with `l < φ u` as a condition. A larger function then gives a larger set.

The poset satisfies the countable chain condition, and it adds a dominating real and a Cohen real.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CanjarIteration Hechler

variable {J x y s t φ ψ : ZFSet.{u}}

/-- The number `c` is the code of the pair `(u, l)`. -/
abbrev Codes (J u l c : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair u l) c ∈ J

/-- The set `x` represents the pair `(s, φ)`. -/
def Reads (J x s φ : ZFSet.{u}) : Prop :=
  HasStem s x ∧
    (∀ c ∈ ZFSet.omega.{u}, c ∈ x → ∃ u ∈ FS.{u}, ∃ l ∈ ZFSet.omega.{u}, Codes J u l c) ∧
      ∀ u ∈ FS.{u}, ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair u m ∈ φ → ∀ l ∈ ZFSet.omega.{u},
        ∀ c ∈ ZFSet.omega.{u}, Codes J u l c → (c ∈ x ↔ l ∈ m)

private theorem mem_iff_apply {A B f x y : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x y ∈ f ↔ y = apply f x :=
  ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)⟩

/-- The codes in `x` are given by the values of `φ`. -/
theorem Reads.code_mem_iff (h : Reads J x s φ) (hφ : ZFSet.IsFunc FS ZFSet.omega φ)
    {u l c : ZFSet.{u}} (hu : u ∈ FS.{u}) (hl : l ∈ ZFSet.omega.{u}) (hc : c ∈ ZFSet.omega.{u})
    (hj : Codes J u l c) : c ∈ x ↔ l ∈ apply φ u :=
  h.2.2 u hu _ (apply_mem_codomain hφ hu) ((mem_iff_apply hφ hu).mpr rfl) l hl c hc hj

/-- The formula for the conditions. The variables are a set, `ω`, the set of finite sequences and
the coding function. -/
def HechlerCond (x w F J : ZFSet.{u}) : Prop :=
  ∃ s ∈ F, (s ⊆ x ∧ ∀ z ∈ x, z ∈ s ∨ z ∈ w) ∧
    (∀ c ∈ w, c ∈ x → ∃ u ∈ F, ∃ l ∈ w, Codes J u l c) ∧
      ∀ u ∈ F, ∃ m ∈ w, ∀ l ∈ w, ∀ c ∈ w, Codes J u l c → (c ∈ x ↔ l ∈ m)

/-- The formula for the order. -/
def HechlerOrder (x y w F J : ZFSet.{u}) : Prop :=
  y ⊆ x ∧ ∀ u ∈ F, (∀ z ∈ y, z ∈ w ∨ z ∈ u) → ∀ k ∈ w, (∃ v ∈ F, v = snoc u k ∧ v ⊆ x) →
    ∀ l ∈ w, ∀ c ∈ w, Codes J u l c → c ∈ y → l ∈ k

private theorem codes_def (u l c J : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Codes (ρ J) (ρ u) (ρ l) (ρ c) :=
  Filling.pureDelta0_val J u l c

/-- The formula for the conditions is bounded. -/
theorem hechlerCond_def : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    HechlerCond (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
  .bex 2 (((PureDelta0.subset 0 1).and (.ball 1 ((PureDelta0.mem 0 1).or (.mem 0 3)))).and
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).imp (.bex 4 (.bex 4 (codes_def 1 0 2 7))))).and
      (.ball 3 (.bex 3 (.ball 4 (.ball 5 ((codes_def 3 1 0 8).imp
        ((PureDelta0.mem 0 5).iff (.mem 1 2)))))))))

/-- The formula for the order is bounded. -/
theorem hechlerOrder_def : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    HechlerOrder (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  (PureDelta0.subset 1 0).and (.ball 3 ((PureDelta0.ball 2 ((PureDelta0.mem 0 4).or
    (.mem 0 1))).imp (.ball 3 ((PureDelta0.bex 5 ((PureDelta0.isSnoc 2 1 0).and
      (.subset 0 3))).imp (.ball 4 (.ball 5 ((codes_def 3 1 0 8).imp
        ((PureDelta0.mem 0 5).imp (.mem 1 2)))))))))

/-- The function represented by `x`. -/
def readFun (J x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun u m ↦ ∀ l ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u}, Codes J u l c →
    (c ∈ x ↔ l ∈ m)) FS ZFSet.omega

/-- The function represented by an element of a model belongs to the model. -/
theorem readFun_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hJ : J ∈ V) (hx : x ∈ V) :
    readFun J x ∈ V := by
  have hF : FS.{u} ∈ V := FS_mem
  exact pairSep_mem (by
    unfold Definable2 Codes
    definable_terms) hF omega_mem

section Coding

variable (hJ : IsInjection (ZFSet.prod FS ZFSet.omega) ZFSet.omega J)

include hJ

private theorem exists_code {u l : ZFSet.{u}} (hu : u ∈ FS.{u}) (hl : l ∈ ZFSet.omega.{u}) :
    ∃ c ∈ ZFSet.omega.{u}, Codes J u l c := by
  obtain ⟨c, hc, -⟩ := hJ.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hu, hl⟩)
  exact ⟨c, (ZFSet.pair_mem_prod.mp (hJ.1.1 hc)).2, hc⟩

/-- Every condition represents a pair. -/
theorem HechlerCond.exists_reads (h : HechlerCond x ZFSet.omega FS J) :
    ZFSet.IsFunc FS ZFSet.omega (readFun J x) ∧ ∃ s ∈ FS.{u}, Reads J x s (readFun J x) := by
  obtain ⟨s, hs, hst, hc, hm⟩ := h
  refine ⟨⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, s, hs, hst, hc, fun u _ m _ hum ↦
    (Filling.pair_mem_pairSep.mp hum).2.2⟩
  · obtain ⟨u, hu, m, hm, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hu, hm⟩
  · obtain ⟨m, hmw, h⟩ := hm u hu
    refine ⟨m, Filling.pair_mem_pairSep.mpr ⟨hu, hmw, h⟩, fun n hn ↦ ?_⟩
    obtain ⟨-, hnw, h'⟩ := Filling.pair_mem_pairSep.mp hn
    ext l
    constructor <;> intro hl
    · obtain ⟨c, hc, hj⟩ := exists_code hJ hu (isOrdinal_omega.isTransitive _ hnw hl)
      have hlw := isOrdinal_omega.isTransitive _ hnw hl
      exact (h l hlw c hc hj).mp ((h' l hlw c hc hj).mpr hl)
    · obtain ⟨c, hc, hj⟩ := exists_code hJ hu (isOrdinal_omega.isTransitive _ hmw hl)
      have hlw := isOrdinal_omega.isTransitive _ hmw hl
      exact (h' l hlw c hc hj).mp ((h l hlw c hc hj).mpr hl)

omit hJ in
/-- A set which represents a pair is a condition. -/
theorem Reads.cond (h : Reads J x s φ) (hs : s ∈ FS.{u}) (hφ : ZFSet.IsFunc FS ZFSet.omega φ) :
    HechlerCond x ZFSet.omega FS J :=
  ⟨s, hs, h.1, h.2.1, fun _ hu ↦ ⟨_, apply_mem_codomain hφ hu, fun _ hl _ hc hj ↦
    h.code_mem_iff hφ hu hl hc hj⟩⟩

/-- The order between the represented pairs. -/
theorem Reads.order_iff (h : Reads J x s φ) (h' : Reads J y t ψ) (ht : t ∈ FS.{u})
    (hφ : ZFSet.IsFunc FS ZFSet.omega φ) (hψ : ZFSet.IsFunc FS ZFSet.omega ψ) :
    HechlerOrder x y ZFSet.omega FS J ↔ HLe s φ t ψ := by
  have hlt {u l : ZFSet.{u}} (hu : u ∈ FS.{u}) (hl : l ∈ apply ψ u) : l ∈ ZFSet.omega.{u} :=
    isOrdinal_omega.isTransitive _ (apply_mem_codomain hψ hu) hl
  constructor
  · rintro ⟨hxy, h3⟩
    refine ⟨(h.1.subset_iff ht).mp (h'.1.1.trans hxy), fun u hu l hl ↦ ?_,
      fun u hu k hk htu hus l hl ↦ ?_⟩ <;> obtain ⟨c, hc, hj⟩ := exists_code hJ hu (hlt hu hl)
    · exact (h.code_mem_iff hφ hu (hlt hu hl) hc hj).mp
        (hxy ((h'.code_mem_iff hψ hu (hlt hu hl) hc hj).mpr hl))
    · exact h3 u hu (fun z hz ↦ ((h'.1.2 z hz).symm).imp_right (htu ·)) k hk
        ⟨_, snoc_mem_finSeqs hu hk, rfl, hus.trans h.1.1⟩ l (hlt hu hl) c hc hj
          ((h'.code_mem_iff hψ hu (hlt hu hl) hc hj).mpr hl)
  · rintro ⟨hts, hle, h3⟩
    refine ⟨fun z hz ↦ ?_, fun u hu htu k hk ⟨_, hv, rfl, hvx⟩ l hl c hc hj hcy ↦ ?_⟩
    · rcases h'.1.2 z hz with hzt | hzw
      · exact h.1.1 (hts hzt)
      · obtain ⟨u, hu, l, hl, hj⟩ := h'.2.1 z hzw hz
        exact (h.code_mem_iff hφ hu hl hzw hj).mpr
          (hle u hu ((h'.code_mem_iff hψ hu hl hzw hj).mp hz))
    · exact h3 u hu k hk (fun z hz ↦ (htu z (h'.1.1 hz)).resolve_left (notMem_omega_of_mem ht hz))
        ((h.1.subset_iff hv).mp hvx) ((h'.code_mem_iff hψ hu hl hc hj).mp hcy)

/-- Every pair is represented. -/
theorem exists_reads {V : Set ZFSet.{u}} [TransitiveModel V] (hJV : J ∈ V) (hs : s ∈ FS.{u})
    (hφV : φ ∈ V) (hφ : ZFSet.IsFunc FS ZFSet.omega φ) :
    ∃ x ∈ V, x ⊆ base ∧ Reads J x s φ := by
  have hF : FS.{u} ∈ V := FS_mem
  let Y := ZFSet.sep (fun c ↦ ∃ u ∈ FS.{u}, ∃ l ∈ ZFSet.omega.{u}, Codes J u l c ∧
    ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair u m ∈ φ ∧ l ∈ m) ZFSet.omega
  have hY : Y ∈ V := sep_mem' omega_mem (by
    unfold Codes
    definable_terms)
  have hYw : Y ⊆ ZFSet.omega := ZFSet.sep_subset
  have hc {c : ZFSet.{u}} (hc : c ∈ ZFSet.omega.{u}) : c ∈ s ∪ Y ↔ c ∈ Y :=
    ZFSet.mem_union.trans (or_iff_right fun h ↦ notMem_omega_of_mem hs h hc)
  refine ⟨s ∪ Y, union_mem (TransitiveModel.trans hF hs) hY, union_subset_base hs hYw,
    hasStem_union hYw, fun c hcw hcx ↦ ?_, fun u hu m hm hum l hl c hcw hj ↦ (hc hcw).trans ?_⟩
  · obtain ⟨-, u, hu, l, hl, hj, -⟩ := ZFSet.mem_sep.mp ((hc hcw).mp hcx)
    exact ⟨u, hu, l, hl, hj⟩
  · refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨hcw, u, hu, l, hl, hj, m, hm, hum, h⟩⟩
    rintro ⟨-, u', hu', l', hl', hj', m', -, hum', h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hJ.2 _ (ZFSet.pair_mem_prod.mpr ⟨hu, hl⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hu', hl'⟩) c hcw hj hj')
    exact (isFunction_of_isFunc hφ).2 _ _ _ hum' hum ▸ h

end Coding

/-- The empty set represents the empty sequence and the function with value `0`. -/
theorem reads_empty : Reads J ∅ ∅ (ZFSet.prod FS {∅}) := by
  refine ⟨⟨fun _ h ↦ h, fun _ h ↦ .inl h⟩, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun u _ m _ hum l _ c _ _ ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hum).2
  exact iff_of_false (ZFSet.notMem_empty _) (ZFSet.notMem_empty _)

/-- The function with value `0`. -/
theorem isFunc_zero : ZFSet.IsFunc FS.{u} ZFSet.omega (ZFSet.prod FS {∅}) := by
  refine ⟨fun z hz ↦ ?_, fun u hu ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
    ⟨hu, ZFSet.mem_singleton.mpr rfl⟩, fun m hm ↦
      ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hm).2⟩⟩
  obtain ⟨u, hu, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mp hm ▸ ZFSet.omega_zero⟩

/-- The formulas for the conditions of Hechler forcing. -/
def hechlerBounded (M : CTM.{u}) (hJM : J ∈ M.carrier)
    (hJ : IsInjection (ZFSet.prod FS ZFSet.omega) ZFSet.omega J) : BoundedPoset M where
  env := fun | 0 => ZFSet.omega | 1 => FS | _ => J
  env_mem := by
    rintro (_ | _ | i)
    exacts [omega_mem, FS_mem, hJM]
  C := fun ρ ↦ HechlerCond (ρ 0) (ρ 1) (ρ 2) (ρ 3)
  C_def := hechlerCond_def
  L := fun ρ ↦ HechlerOrder (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  L_def := hechlerOrder_def
  refl := fun x _ h ↦ by
    obtain ⟨hf, s, hs, h⟩ := HechlerCond.exists_reads hJ h
    exact (h.order_iff hJ h hs hf hf).mpr .refl
  trans := fun x _ y _ z _ hx hy hz h h' ↦ by
    obtain ⟨hf, s, hs, hx⟩ := HechlerCond.exists_reads hJ hx
    obtain ⟨hg, t, ht, hy⟩ := HechlerCond.exists_reads hJ hy
    obtain ⟨hk, r, hr, hz⟩ := HechlerCond.exists_reads hJ hz
    exact (hx.order_iff hJ hz hr hf hk).mpr (((hx.order_iff hJ hy ht hf hg).mp h).trans
      ((hy.order_iff hJ hz hr hg hk).mp h') hs ht)
  empty := reads_empty.cond empty_mem_finSeqs_omega isFunc_zero
  le_empty := fun _ _ _ ↦ ⟨ZFSet.empty_subset _,
    fun _ _ _ _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

section Poset

variable {M : CTM.{u}} (hJM : J ∈ M.carrier)
  (hJ : IsInjection (ZFSet.prod FS ZFSet.omega) ZFSet.omega J) {V : Set ZFSet.{u}}
  [TransitiveModel V] (hV : M.carrier ⊆ V)

private theorem mem_funs : φ ∈ funsIn V FS.{u} ZFSet.omega.{u} ↔
    φ ∈ V ∧ ZFSet.IsFunc FS ZFSet.omega φ := mem_funsIn FS_mem omega_mem

/-- Every condition represents a pair in the model. -/
theorem hechler_reads (hx : x ∈ ((hechlerBounded M hJM hJ).poset hV).P) :
    ∃ s ∈ FS.{u}, ∃ φ ∈ funsIn V FS.{u} ZFSet.omega.{u}, Reads J x s φ := by
  obtain ⟨hxV, -, hx⟩ := (BoundedPoset.mem_poset hV).mp hx
  obtain ⟨hf, s, hs, h⟩ := HechlerCond.exists_reads hJ hx
  exact ⟨s, hs, _, mem_funs.mpr ⟨readFun_mem (hV hJM) hxV, hf⟩, h⟩

/-- Every pair in the model is represented by a condition. -/
theorem exists_hechler (hs : s ∈ FS.{u}) (hφ : φ ∈ funsIn V FS.{u} ZFSet.omega.{u}) :
    ∃ x ∈ ((hechlerBounded M hJM hJ).poset hV).P, Reads J x s φ := by
  obtain ⟨hφV, hf⟩ := mem_funs.mp hφ
  obtain ⟨x, hxV, hxb, h⟩ := exists_reads hJ (hV hJM) hs hφV hf
  exact ⟨x, (BoundedPoset.mem_poset hV).mpr ⟨hxV, hxb, h.cond hs hf⟩, h⟩

/-- The order of the poset is the order of the represented pairs. -/
theorem hechler_le (hx : x ∈ ((hechlerBounded M hJM hJ).poset hV).P)
    (hy : y ∈ ((hechlerBounded M hJM hJ).poset hV).P) (h : Reads J x s φ) (h' : Reads J y t ψ)
    (ht : t ∈ FS.{u}) (hφ : φ ∈ funsIn V FS.{u} ZFSet.omega.{u})
    (hψ : ψ ∈ funsIn V FS.{u} ZFSet.omega.{u}) :
    ((hechlerBounded M hJM hJ).poset hV).Le x y ↔ HLe s φ t ψ := by
  have hx := (BoundedPoset.mem_poset hV).mp hx
  have hy := (BoundedPoset.mem_poset hV).mp hy
  rw [BoundedPoset.poset_le, ← h.order_iff hJ h' ht (mem_funs.mp hφ).2 (mem_funs.mp hψ).2]
  exact ⟨fun h ↦ h.2.2.2.2, fun h ↦ ⟨hx.1, hy.1, hx.2, hy.2, h⟩⟩

/-- The poset satisfies the countable chain condition. -/
theorem hasCCC_hechler : HasCCC V ((hechlerBounded M hJM hJ).poset hV) := by
  refine hasCCC_of_stems (fun x hx ↦ ?_) fun r hr x hx y hy hrx hry ↦ ?_
  · obtain ⟨s, hs, φ, -, h⟩ := hechler_reads hJM hJ hV hx
    exact ⟨s, hs, h.1⟩
  · obtain ⟨s, hs, φ, hφ, h⟩ := hechler_reads hJM hJ hV hx
    obtain ⟨t, ht, ψ, hψ, h'⟩ := hechler_reads hJM hJ hV hy
    obtain rfl := HasStem.unique hr hs hrx h.1
    obtain rfl := HasStem.unique hr ht hry h'.1
    obtain ⟨χ, hχ, hu⟩ := exists_upper hφ hψ
    obtain ⟨z, hz, hz'⟩ := exists_hechler hJM hJ hV hr hχ
    exact ⟨z, hz, (hechler_le hJM hJ hV hz hx hz' h hr hχ hφ).mpr
      (.of_values fun v hv ↦ (hu v hv).1), (hechler_le hJM hJ hV hz hy hz' h' hr hχ hψ).mpr
        (.of_values fun v hv ↦ (hu v hv).2)⟩

/-- The poset satisfies the isomorphism condition. -/
theorem isPicIn_hechler : IsPicIn V ((hechlerBounded M hJM hJ).poset hV) :=
  BoundedPoset.isPicIn_poset hV (isProperIn_of_hasCCC _ (hasCCC_hechler hJM hJ hV))

/-- The poset is a copy of the forcing with pairs. -/
theorem exists_isCopy_hechler : ∃ e ∈ V, Hechler.IsCopy V
    ((hechlerBounded M hJM hJ).poset hV).le ((hechlerBounded M hJM hJ).poset hV).P e := by
  let Q := (hechlerBounded M hJM hJ).poset hV
  have hP : Q.P ∈ V := Q.P_mem
  have hJV := hV hJM
  have hF : FS.{u} ∈ V := FS_mem
  have hf : funsIn V FS.{u} ZFSet.omega.{u} ∈ V := funsIn_mem hF omega_mem
  let e := ZFSet.pairSep (fun x q ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ funsIn V FS.{u} ZFSet.omega.{u},
    q = ZFSet.pair s φ ∧ Reads J x s φ) Q.P (ZFSet.prod FS (funsIn V FS ZFSet.omega))
  have he : e ∈ V := pairSep_mem (by
    unfold Definable2 Reads HasStem Codes
    definable_terms) hP (prod_mem hF hf)
  have hm {x s φ : ZFSet.{u}} : ZFSet.pair x (ZFSet.pair s φ) ∈ e ↔
      x ∈ Q.P ∧ s ∈ FS.{u} ∧ φ ∈ funsIn V FS.{u} ZFSet.omega.{u} ∧ Reads J x s φ := by
    refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨-, s', hs, φ', hφ, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hs, hφ, hx⟩
    · exact fun ⟨hs, hφ, hx⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩, s, hs, φ, hφ, rfl, hx⟩
  refine ⟨e, he, fun x hx ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨ZFSet.prod FS {∅}, ?_, fun u hu ↦ ?_, ?_⟩, ?_⟩
  · obtain ⟨s, hs, φ, hφ, h⟩ := hechler_reads hJM hJ hV hx
    exact ⟨s, hs, φ, hφ, hm.mpr ⟨hx, hs, hφ, h⟩⟩
  · obtain ⟨x, hx, h⟩ := exists_hechler hJM hJ hV hs hφ
    exact ⟨x, hx, hm.mpr ⟨hx, hs, hφ, h⟩⟩
  · exact mem_funs.mpr ⟨prod_mem hF (singleton_mem (empty_mem V)), isFunc_zero⟩
  · exact ((mem_iff_apply isFunc_zero hu).mp (ZFSet.pair_mem_prod.mpr
      ⟨hu, ZFSet.mem_singleton.mpr rfl⟩)).symm
  · exact hm.mpr ⟨Q.one_mem_P, empty_mem_finSeqs_omega, mem_funs.mpr
      ⟨prod_mem hF (singleton_mem (empty_mem V)), isFunc_zero⟩, reads_empty⟩
  · intro x hxP y hyP s _ t ht φ hφ ψ hψ hx hy
    exact hechler_le hJM hJ hV hxP hyP (hm.mp hx).2.2.2 (hm.mp hy).2.2.2 ht hφ hψ

end Poset

section Reals

variable {M N : CTM.{u}} (hJM : J ∈ M.carrier)
  (hJ : IsInjection (ZFSet.prod FS ZFSet.omega) ZFSet.omega J) (hN : M.carrier ⊆ N.carrier)

private theorem exists_hechler_stems {H : Set ZFSet.{u}}
    (hH : IsGeneric ((hechlerBounded M hJM hJ).poset hN) H) :
    ∃ S ∈ (N.extend _ hH).carrier, IsStems N.carrier S := by
  obtain ⟨e, he, hc⟩ := exists_isCopy_hechler hJM hJ hN
  obtain ⟨h1, h2, h3, h4⟩ := genericSet_spec hH
  exact exists_stems hc (ForcingPoset.le_mem _) (ForcingPoset.P_mem _) he
    (subset_genericExtension _ hH.one_mem) h1 h2 h3 h4

/-- There are infinitely many even and infinitely many odd natural numbers. -/
private theorem often_evens : Often (· ∈ evens ZFSet.omega.{u}) ∧
    Often (· ∉ evens ZFSet.omega.{u}) := by
  have h (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) : ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
      insert j j ∈ ZFSet.omega.{u} ∧ m ∈ insert j j ∧
        (insert j j ∈ evens ZFSet.omega.{u} ↔ j ∉ evens ZFSet.omega.{u}) := by
    have h1 := ZFSet.omega_succ hm
    have h2 := ZFSet.omega_succ h1
    exact ⟨_, h1, ZFSet.mem_insert _ _, h2, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
      succ_mem_evens h1 h2⟩
  constructor <;> intro m hm <;> obtain ⟨j, hj, hmj, hj', hmj', hi⟩ := h m hm <;>
    by_cases he : j ∈ evens ZFSet.omega.{u}
  exacts [⟨j, hj, hmj, he⟩, ⟨_, hj', hmj', hi.mpr he⟩, ⟨_, hj', hmj', fun h ↦ hi.mp h he⟩,
    ⟨j, hj, hmj, he⟩]

/-- Hechler forcing adds a dominating real. -/
theorem addsDominating_hechler : AddsDominating N ((hechlerBounded M hJM hJ).poset hN) :=
  fun H hH ↦ by
    obtain ⟨S, hS, h⟩ := exists_hechler_stems hJM hJ hN hH
    obtain ⟨h1, h2⟩ := often_evens.{u}
    exact ⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc h1 h2⟩, fun f hf ↦
      h.dominates h1 h2 hf⟩

/-- Hechler forcing adds a Cohen real. -/
theorem addsCohen_hechler : AddsCohen N ((hechlerBounded M hJM hJ).poset hN) := fun H hH ↦ by
  obtain ⟨S, hS, h⟩ := exists_hechler_stems hJM hJ hN hH
  obtain ⟨h1, h2⟩ := often_evens.{u}
  exact h.exists_cohen (evens_mem omega_mem) h1 h2 (subset_genericExtension _ hH.one_mem) hS

end Reals

/-- There are countably many pairs of a finite sequence and a natural number. -/
theorem isCountableIn_pairs (M : CTM.{u}) :
    IsCountableIn M.carrier (ZFSet.prod FS.{u} ZFSet.omega) :=
  isCountableIn_prod FS_mem omega_mem isCountableIn_finSeqs_omega isCountableIn_omega

/-- A code in the model for the pairs of a finite sequence and a natural number. -/
def pairCode (M : CTM.{u}) : ZFSet.{u} :=
  Classical.choose (isCountableIn_pairs M)

/-- The code of the pairs belongs to the model. -/
theorem pairCode_mem (M : CTM.{u}) : pairCode M ∈ M.carrier :=
  (Classical.choose_spec (isCountableIn_pairs M)).1

/-- The code of the pairs is injective. -/
theorem isInjection_pairCode (M : CTM.{u}) :
    IsInjection (ZFSet.prod FS ZFSet.omega) ZFSet.omega (pairCode M) :=
  (Classical.choose_spec (isCountableIn_pairs M)).2

section Spec

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **Hechler forcing as an iterand.** -/
def hechlerSpec : CSIterSpec M κ :=
  (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M)).spec hκ ho

/-- The Hechler iterands satisfy the isomorphism condition. -/
theorem supplies_hechler_isPicIn : Supplies (hechlerSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ isPicIn_hechler _ _ hN

/-- The Hechler iterands add dominating reals. -/
theorem supplies_hechler_addsDominating : Supplies (hechlerSpec M hκ ho) AddsDominating :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ addsDominating_hechler _ _ hN

/-- The Hechler iterands add Cohen reals. -/
theorem supplies_hechler_addsCohen : Supplies (hechlerSpec M hκ ho) AddsCohen :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ addsCohen_hechler _ _ hN

/-- The Hechler iterands add reals. -/
theorem supplies_hechler_addsReal : Supplies (hechlerSpec M hκ ho) AddsReal :=
  (supplies_hechler_addsCohen M hκ ho).mono fun _ _ h ↦ h.addsReal

end Spec

end TopologyByExample.Forcing.ProperIteration
