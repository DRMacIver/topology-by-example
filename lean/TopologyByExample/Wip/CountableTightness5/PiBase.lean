/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Tame
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Wip.CountableTightness5.Closure

/-!
# Countable local pi-bases in finite products

A compact space of countable tightness has no free sequence of length `ω₁`. For a family of spaces
`X i` on `ω₁`, which need not be compact, we state this with the base only: `R` is a relation
between basic sets which is stronger than "the closure of the first set is contained in the second
one", and there are no uncountable systems of pairs `(D c, G c)` of basic neighbourhoods of a point
such that `D c` and `G c` are related and such that for finite sets `a < b` some point belongs to
`D c` for `c` in `a`, but not to `G c` for `c` in `b`.

We show that then the subsets of finite products have countable local pi-bases. Suppose that `L` has
no countable local pi-base at `t`. There are uncountably many neighbourhoods `O b` of `t` such that
each neighbourhood `o` of `t` contains, for each finite set `a` of late indices, a point of `L`
outside all `O b` with `b` in `a`. If at the index `i` such points could not be found arbitrarily
close to `t`, then there would be a system as above at the index `i`. Hence, one index after the
other, we may assume that they are close to `t` at all indices. But then they belong to `O b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A R : ZFSet.{u}}
variable {D L O a b d e f g i o p q s t v w x y z β γ : ZFSet.{u}}

/-- The basic sets with number `d c` and `g c`, for `c` in `C`, form a free system at the index `i`:
for finite sets `a` and `b` such that all members of `a` are smaller than those of `b`, some point
belongs to the sets `d c` with `c` in `a`, but not to the sets `g c` with `c` in `b`. -/
def IsFreeSystem (V : Set ZFSet.{u}) [TransitiveModel V] (U i C d g : ZFSet.{u}) : Prop :=
  ∀ a ∈ b3FinSubsetsIn V C, ∀ b ∈ b3FinSubsetsIn V C, (∀ c ∈ a, ∀ c' ∈ b, c ∈ c') →
    ∃ y ∈ aleph1In V, (∀ c ∈ a, At U i (apply d c) y) ∧ ∀ c ∈ b, ¬ At U i (apply g c) y

/-- The relation `R` between basic sets implies that the closure of the first set is contained in
the second one, each neighbourhood of a point contains a related one, and there are no uncountable
free systems of related neighbourhoods of a point. -/
structure TightBase (V : Set ZFSet.{u}) [TransitiveModel V] (X U R : ZFSet.{u}) : Prop where
  mem : R ∈ V
  apart : ∀ i ∈ X, ∀ β ∈ aleph1In V, ∀ γ ∈ aleph1In V, At R i β γ → ∀ x ∈ aleph1In V,
    ¬ At U i γ x → ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → ¬ At U i β y
  regular : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x →
    ∃ β ∈ aleph1In V, At U i β x ∧ At R i β γ
  tight : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ C ∈ V, C ⊆ aleph1In V →
    (∀ α ∈ aleph1In V, ∃ c ∈ C, α ∈ c) → ∀ d ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) d →
      ∀ g ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) g →
        (∀ c ∈ C, At U i (apply d c) x ∧ At U i (apply g c) x ∧ At R i (apply d c) (apply g c)) →
          ¬ IsFreeSystem V U i C d g

namespace Spaces

variable (S : Spaces V X U A)

include S

/-- Finitely many neighbourhoods of a point contain a common one. -/
theorem exists_common (hi : i ∈ X) (hx : x ∈ aleph1In V) {B : Set ZFSet.{u}} (hB : B.Finite)
    {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ b ∈ B, F b ∈ aleph1In V ∧ At U i (F b) x) :
    ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → ∀ b ∈ B, At U i (F b) y := by
  refine hB.induction_on_subset _ ?_ ?_
  · obtain ⟨η, hη, h⟩ := S.cover i hi x hx
    exact ⟨η, hη, h, fun _ _ _ _ h ↦ h.elim⟩
  · rintro b B' hb - - ⟨η, hη, h1, h2⟩
    obtain ⟨θ, hθ, h3, h4⟩ := S.inter i hi x hx η hη _ (hF b hb).1 h1 (hF b hb).2
    refine ⟨θ, hθ, h3, fun y hy h ↦ ?_⟩
    rintro c (rfl | hc)
    exacts [(h4 y hy h).2, h2 y hy (h4 y hy h).1 c hc]

end Spaces

/-- The set `L` has no countable local pi-base at `t`. -/
def NoPiBase (V : Set ZFSet.{u}) [TransitiveModel V] (X U v L t : ZFSet.{u}) : Prop :=
  ∀ P ∈ V, P ⊆ tuples V X v → IsCountableIn V P → (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) →
    ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧ ∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p ∧
      ¬ Within V X U s ∅ o

/-- For each neighbourhood `o` of `t` and all late finite subsets `a` of `D` some point of `L` in
`o`, which belongs to a given neighbourhood of `t` at the indices in `w`, is outside all boxes `O b`
with `b` in `a`. -/
def Spread (V : Set ZFSet.{u}) [TransitiveModel V] (X U v L t O D w : ZFSet.{u}) : Prop :=
  ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ η ∈ aleph1In V, ∀ a ∈ b3FinSubsetsIn V D,
    (∀ b ∈ a, η ∈ b) → ∀ e ∈ tuples V X w, Within V X U t ∅ e → ∃ x ∈ L,
      Within V X U x ∅ o ∧ Within V X U x ∅ e ∧ ∀ b ∈ a, ∀ q ∈ tuples V X v,
        ZFSet.pair b q ∈ O → ¬ Within V X U x ∅ q

namespace TightBase

variable (T : TightBase V X U R) (S : Spaces V X U A)

include T S

/-- **Neighbourhoods which leave out points.** If `L` has no countable local pi-base at `t`, then
there are uncountably many neighbourhoods of `t` such that each neighbourhood of `t` contains points
of `L` outside finitely many late ones. -/
theorem exists_spread (hv : v ∈ b3FinSubsetsIn V X) (hL : L ∈ V) (hLs : L ⊆ tuples V X v)
    (ht : t ∈ L) (hno : NoPiBase V X U v L t) : ∃ O ∈ V, ∃ D ∈ V,
      ZFSet.IsFunc (aleph1In V) (tuples V X v) O ∧ D ⊆ aleph1In V ∧
      (∀ α ∈ aleph1In V, ∃ δ ∈ D, α ∈ δ) ∧ (∀ b ∈ aleph1In V, Within V X U t ∅ (apply O b)) ∧
      Spread V X U v L t O D ∅ := by
  have hX := S.index_mem
  have hU := S.open_mem
  have h1 := aleph1In_mem (M := V)
  have hvV := fin_mem hX hv
  have hvf := ((mem_finSubsetsIn_iff hX).mp hv).2
  have hT := tuples_mem hX hvV
  have htt := hLs ht
  have htV := trans hL ht
  have hw := S.definable_within
  -- an enumeration of all boxes
  obtain ⟨e, he, hef, hes⟩ : HasSurjectionIn V (aleph1In V) (tuples V X v) := by
    have hP := prod_mem hvV h1
    refine hasSurjectionIn_of_hasInjectionIn hT h1 htt ?_
    refine hasInjectionIn_trans hT (b3FinSubsetsIn_mem hP) h1 (hasInjectionIn_of_subset hT ?_)
      (b3_hasInjectionIn_finSubsetsIn hP h1 (isCardinalIn_alephNatIn 1) omega_subset_aleph1In ?_)
    · intro s hs
      obtain ⟨hs1, hs2⟩ := mem_tuples.mp hs
      exact (mem_finSubsetsIn_iff hP).mpr ⟨hs2.1, ((mem_boxes hX).mp hs1).2⟩
    · exact hasInjectionIn_prod_of_bounds h1 (isCardinalIn_alephNatIn 1) omega_subset_aleph1In hvV
        h1 (hasInjectionIn_trans hvV omega_mem h1 (CccPrecaliber.isCountableIn_of_finite hvV hvf)
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) (hasInjectionIn_refl h1)
  have hee {a q} (ha : a ∈ aleph1In V) : ZFSet.pair a q ∈ e ↔ q = apply e a :=
    (pair_mem_func hef).trans (and_iff_right ha)
  let M (a : ZFSet.{u}) : Prop := ∃ q ∈ tuples V X v, ZFSet.pair a q ∈ e ∧
    ∃ s ∈ L, Within V X U s ∅ q
  have hM : Definable1 V M := by have := empty_mem V; unfold M; zfdef [hw]
  have hMi {a} (ha : a ∈ aleph1In V) : M a ↔ ∃ s ∈ L, Within V X U s ∅ (apply e a) := by
    constructor
    · rintro ⟨q, -, hq, h⟩
      rwa [(hee ha).mp hq] at h
    · exact fun h ↦ ⟨_, apply_mem_codomain hef ha, (hee ha).mpr rfl, h⟩
  -- the neighbourhoods
  let N (s o : ZFSet.{u}) : Prop := ∃ i ∈ X, ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ s ∧
    ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ o ∧ ∃ η ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η x) ∈ U ∧
      ∀ y ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η y) ∈ U → ¬ ZFSet.pair i (ZFSet.pair γ y) ∈ U
  have hN : Definable2 V N := by unfold N; zfdef
  obtain ⟨O, hO, hOf, hOP⟩ := exists_selector_of_definable h1 hT (P := fun b o ↦
    Within V X U t ∅ o ∧ ∀ a ∈ b, M a → ∃ s ∈ L, (∀ q ∈ tuples V X v, ZFSet.pair a q ∈ e →
      Within V X U s ∅ q) ∧ N s o) (by have := empty_mem V; zfdef [hw, hM, hN]) fun b hb ↦ by
    have hbV := trans h1 hb
    have hba {a} (ha : a ∈ b) : a ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ha hb
    have hR : Definable2 V fun a q ↦ ZFSet.pair a q ∈ e := by zfdef
    let P := ZFSet.sep (fun q ↦ ∃ a ∈ b, ZFSet.pair a q ∈ e ∧ M a) (tuples V X v)
    have hP : P ∈ V := sep_mem_of_definable (by zfdef [hM]) hT
    have hPc : IsCountableIn V P := by
      refine isCountableIn_of_subset hP (sep_mem_of_definable (by zfdef) hT) (fun q hq ↦ ?_)
        (CccPrecaliber.isCountableIn_biUnion hbV hT (isCountableIn_of_mem_aleph1In hb) hR
          fun a ha ↦ ?_)
      · obtain ⟨h, a, ha, h', -⟩ := ZFSet.mem_sep.mp hq
        exact ZFSet.mem_sep.mpr ⟨h, a, ha, h'⟩
      · have haV := trans h1 (hba ha)
        exact CccPrecaliber.isCountableIn_of_finite (sep_mem_of_definable (by zfdef) hT)
          ((Set.finite_singleton (apply e a)).subset fun q hq ↦
            (hee (hba ha)).mp (ZFSet.mem_sep.mp hq).2)
    obtain ⟨o', ho', hto', hPo⟩ := hno P hP ZFSet.sep_subset hPc fun p hp ↦ by
      obtain ⟨-, a, ha, hap, hMa⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨s, hs, h⟩ := (hMi (hba ha)).mp hMa
      exact ⟨s, hs, (hee (hba ha)).mp hap ▸ h⟩
    rw [within_iff hX hv (fun _ h ↦ h) htt ho'] at hto'
    obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun i β ↦ At U i β (apply t i) ∧
      At R i β (apply o' i)) fun i hi ↦ T.regular i (fin_sub hX hv hi) _ (tuple_apply_mem htt hi) _
        (tuple_apply_mem ho' hi) (hto' i hi)
    refine ⟨o, ho, (within_iff hX hv (fun _ h ↦ h) htt ho).mpr fun i hi ↦ (hoP i hi).1,
      fun a ha hMa ↦ ?_⟩
    have hp := apply_mem_codomain hef (hba ha)
    obtain ⟨s, hs, hsp, hso⟩ := hPo _ (ZFSet.mem_sep.mpr ⟨hp, a, ha, (hee (hba ha)).mpr rfl, hMa⟩)
    have hst := hLs hs
    refine ⟨s, hs, fun q _ hq ↦ (hee (hba ha)).mp hq ▸ hsp, ?_⟩
    rw [within_iff hX hv (fun _ h ↦ h) hst ho'] at hso
    push Not at hso
    obtain ⟨i, hi, hio⟩ := hso
    obtain ⟨η, hη, h2, h3⟩ := T.apart i (fin_sub hX hv hi) _ (tuple_apply_mem ho hi) _
      (tuple_apply_mem ho' hi) (hoP i hi).2 _ (tuple_apply_mem hst hi) hio
    exact ⟨i, fin_sub hX hv hi, _, tuple_apply_mem hst hi, (pair_mem_tuple hst).mpr ⟨hi, rfl⟩, _,
      tuple_apply_mem ho hi, (pair_mem_tuple ho).mpr ⟨hi, rfl⟩, η, hη, h2, h3⟩
  have hOO {a q} (ha : a ∈ aleph1In V) : ZFSet.pair a q ∈ O ↔ q = apply O a :=
    (pair_mem_func hOf).trans (and_iff_right ha)
  -- the box `k` is a part of the box `a` which misses the neighbourhood `b`
  let G (a b k : ZFSet.{u}) : Prop := M k ∧ ∀ s ∈ L, (∀ q ∈ tuples V X v, ZFSet.pair k q ∈ e →
    Within V X U s ∅ q) → (∀ q ∈ tuples V X v, ZFSet.pair a q ∈ e → Within V X U s ∅ q) ∧
      ∀ q ∈ tuples V X v, ZFSet.pair b q ∈ O → ¬ Within V X U s ∅ q
  have hG : Definable3 V G := by have := empty_mem V; unfold G; zfdef [hw, hM]
  have hGe {a b} (hb : b ∈ aleph1In V) (hab : a ∈ b) (hMa : M a) :
      ∃ k ∈ aleph1In V, G a b k := by
    have ha := isOrdinal_aleph1In.isTransitive.mem_trans hab hb
    have hpa := apply_mem_codomain hef ha
    have hob := apply_mem_codomain hOf hb
    obtain ⟨s, hs, hsa, i, -, x, -, hix, γ, -, hiγ, η, hη, h2, h3⟩ := (hOP b hb).2 a hab hMa
    have hst := hLs hs
    obtain ⟨hi, rfl⟩ := (pair_mem_tuple hst).mp hix
    obtain ⟨-, rfl⟩ := (pair_mem_tuple hob).mp hiγ
    have hsa := (within_iff hX hv (fun _ h ↦ h) hst hpa).mp (hsa _ hpa ((hee ha).mpr rfl))
    obtain ⟨q, hq, hqP⟩ := exists_tuple hX hv (P := fun j β ↦ At U j β (apply s j) ∧
      ∀ y ∈ aleph1In V, At U j β y → At U j (apply (apply e a) j) y ∧ (j = i → At U i η y))
        fun j hj ↦ by
          have hsj := tuple_apply_mem hst hj
          by_cases hji : j = i
          · subst hji
            obtain ⟨β, hβ, h4, h5⟩ := S.inter j (fin_sub hX hv hj) _ hsj _ (tuple_apply_mem hpa hj)
              η hη (hsa j hj) h2
            exact ⟨β, hβ, h4, fun y hy h ↦ ⟨(h5 y hy h).1, fun _ ↦ (h5 y hy h).2⟩⟩
          · exact ⟨_, tuple_apply_mem hpa hj, hsa j hj, fun y _ h ↦ ⟨h, fun h ↦ (hji h).elim⟩⟩
    obtain ⟨k, hk, hkq⟩ := hes q hq
    have hkq := (hee hk).mp hkq
    refine ⟨k, hk, (hMi hk).mpr ⟨s, hs, hkq ▸ (within_iff hX hv (fun _ h ↦ h) hst hq).mpr
      fun j hj ↦ (hqP j hj).1⟩, fun x hx hxk ↦ ?_⟩
    have hxt := hLs hx
    have hxq := (within_iff hX hv (fun _ h ↦ h) hxt hq).mp (hxk q hq ((hee hk).mpr hkq))
    have hxP (j) (hj : j ∈ v) := (hqP j hj).2 _ (tuple_apply_mem hxt hj) (hxq j hj)
    refine ⟨fun q' _ hq' ↦ (hee ha).mp hq' ▸ (within_iff hX hv (fun _ h ↦ h) hxt hpa).mpr
      fun j hj ↦ (hxP j hj).1, fun q' _ hq' hxb ↦ ?_⟩
    rw [(hOO hb).mp hq', within_iff hX hv (fun _ h ↦ h) hxt hob] at hxb
    exact h3 _ (tuple_apply_mem hxt hi) ((hxP i hi).2 rfl) (hxb i hi)
  obtain ⟨D, hD, hD1, hDu, hDc⟩ := exists_closure_points (V := V) (Q := fun c k ↦
    ∀ a ∈ c, ∀ b ∈ c, (∀ x ∈ c, x = a ∨ x = b) → a ∈ b → M a → G a b k) (by zfdef [hM, hG])
      fun c hc ↦ by
        have hc1 := ((mem_finSubsetsIn_iff h1).mp hc).1
        by_cases h : ∃ a ∈ c, ∃ b ∈ c, (∀ x ∈ c, x = a ∨ x = b) ∧ a ∈ b ∧ M a
        · obtain ⟨a, ha, b, hb, hab, h, hMa⟩ := h
          obtain ⟨k, hk, hkG⟩ := hGe (hc1 hb) h hMa
          refine ⟨k, hk, fun a' ha' b' hb' _ h' _ ↦ ?_⟩
          rcases hab a' ha' with rfl | rfl <;> rcases hab b' hb' with rfl | rfl
          exacts [(ZFSet.mem_irrefl _ h').elim, hkG, (ZFSet.mem_asymm h h').elim,
            (ZFSet.mem_irrefl _ h').elim]
        · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun a ha b hb hab h' hMa ↦
            (h ⟨a, ha, b, hb, hab, h', hMa⟩).elim⟩
  -- finitely many neighbourhoods
  have key (ζ : ZFSet.{u}) : ζ ∈ D → ∀ c ∈ b3FinSubsetsIn V D, c ⊆ ζ → ∀ a ∈ ζ, M a →
      (∀ b ∈ c, a ∈ b) → ∃ k ∈ ζ, M k ∧ ∀ s ∈ L, Within V X U s ∅ (apply e k) →
        Within V X U s ∅ (apply e a) ∧ ∀ b ∈ c, ¬ Within V X U s ∅ (apply O b) := by
    induction ζ using ZFSet.inductionOn with | _ ζ ih
    intro hζ c hc hcζ a ha hMa hac
    obtain ⟨hcD, hcf⟩ := (mem_finSubsetsIn_iff hD).mp hc
    by_cases hne : ∃ x, x ∈ c
    swap
    · exact ⟨a, ha, hMa, fun s _ h ↦ ⟨h, fun b hb ↦ (hne ⟨b, hb⟩).elim⟩⟩
    obtain ⟨b, hb, hbm⟩ := exists_greatest (fun _ h ↦ hD1 (hcD h)) hcf hne
    have hc' : ZFSet.sep (fun x ↦ x ∈ b) c ∈ b3FinSubsetsIn V D :=
      (mem_finSubsetsIn_iff hD).mpr ⟨fun x hx ↦ hcD (ZFSet.mem_sep.mp hx).1,
        hcf.subset fun x hx ↦ (ZFSet.mem_sep.mp hx).1⟩
    obtain ⟨k, hk, hMk, hkP⟩ := ih b (hcζ hb) (hcD hb) _ hc' (fun x hx ↦ (ZFSet.mem_sep.mp hx).2)
      a (hac b hb) hMa fun x hx ↦ hac x (ZFSet.mem_sep.mp hx).1
    have hb1 := hD1 (hcD hb)
    have hk1 := isOrdinal_aleph1In.isTransitive.mem_trans hk hb1
    have hζ1 := hD1 hζ
    have hkζ := (isOrdinal_aleph1In.mem hζ1).isTransitive.mem_trans hk (hcζ hb)
    obtain ⟨l, hl, hlP⟩ := hDc ζ hζ {k, b} ((mem_finSubsetsIn_iff h1).mpr ⟨fun x hx ↦ by
      rcases ZFSet.mem_pair.mp hx with rfl | rfl <;> assumption,
      (Set.toFinite {k, b}).subset fun x hx ↦ ZFSet.mem_pair.mp hx⟩) fun x hx ↦ by
        rcases ZFSet.mem_pair.mp hx with rfl | rfl
        exacts [hkζ, hcζ hb]
    obtain ⟨hMl, hlG⟩ := hlP k (ZFSet.mem_pair.mpr (.inl rfl)) b (ZFSet.mem_pair.mpr (.inr rfl))
      (fun x hx ↦ ZFSet.mem_pair.mp hx) hk hMk
    have hl1 := isOrdinal_aleph1In.isTransitive.mem_trans hl hζ1
    refine ⟨l, hl, hMl, fun s hs hsl ↦ ?_⟩
    obtain ⟨h2, h3⟩ := hlG s hs fun q _ hq ↦ (hee hl1).mp hq ▸ hsl
    obtain ⟨h4, h5⟩ := hkP s hs (h2 _ (apply_mem_codomain hef hk1) ((hee hk1).mpr rfl))
    refine ⟨h4, fun x hx ↦ ?_⟩
    rcases hbm x hx with rfl | hxb
    · exact h3 _ (apply_mem_codomain hOf hb1) ((hOO hb1).mpr rfl)
    · exact h5 x (ZFSet.mem_sep.mpr ⟨hx, hxb⟩)
  refine ⟨O, hO, D, hD, hOf, hD1, hDu, fun b hb ↦ (hOP b hb).1, fun o ho hto ↦ ?_⟩
  obtain ⟨a, ha, hao⟩ := hes o ho
  have hao := (hee ha).mp hao
  refine ⟨a, ha, fun c hc hac e' he' _ ↦ ?_⟩
  obtain ⟨hcD, hcf⟩ := (mem_finSubsetsIn_iff hD).mp hc
  obtain ⟨ζ, hζ, haζ, hcζ⟩ : ∃ ζ ∈ D, a ∈ ζ ∧ c ⊆ ζ := by
    by_cases hne : ∃ x, x ∈ c
    · obtain ⟨b, hb, hbm⟩ := exists_greatest (fun _ h ↦ hD1 (hcD h)) hcf hne
      obtain ⟨ζ, hζ, hbζ⟩ := hDu b (hD1 (hcD hb))
      have hζt := (isOrdinal_aleph1In.mem (hD1 hζ)).isTransitive
      refine ⟨ζ, hζ, hζt.mem_trans (hac b hb) hbζ, fun x hx ↦ ?_⟩
      rcases hbm x hx with rfl | h
      exacts [hbζ, hζt.mem_trans h hbζ]
    · obtain ⟨ζ, hζ, h⟩ := hDu a ha
      exact ⟨ζ, hζ, h, fun x hx ↦ (hne ⟨x, hx⟩).elim⟩
  obtain ⟨k, hk, hMk, hkP⟩ := key ζ hζ c hc hcζ a haζ ((hMi ha).mpr ⟨t, ht, hao ▸ hto⟩) hac
  obtain ⟨s, hs, hsk⟩ := (hMi (isOrdinal_aleph1In.isTransitive.mem_trans hk (hD1 hζ))).mp hMk
  obtain ⟨h2, h3⟩ := hkP s hs hsk
  refine ⟨s, hs, hao ▸ h2, fun i _ x _ _ _ γ _ hγ ↦ ?_, fun b hb q _ hq ↦
    (hOO (hD1 (hcD hb))).mp hq ▸ h3 b hb⟩
  exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp ((mem_tuples.mp he').2.1 hγ)).1).elim

/-- **One more index.** If the points of `L` outside late boxes can be found near `t` at the indices
in `w`, then also at one more index. Otherwise there would be a free system at this index. -/
theorem spread_insert (hv : v ∈ b3FinSubsetsIn V X) (hL : L ∈ V) (hLs : L ⊆ tuples V X v)
    (ht : t ∈ L) (hO : O ∈ V) (hD : D ∈ V) (hD1 : D ⊆ aleph1In V)
    {w' : ZFSet.{u}} (hw : w ∈ b3FinSubsetsIn V X) (hwv : w ⊆ v)
    (hw' : w' ∈ b3FinSubsetsIn V X) (hi : i ∈ v) (hwi : ∀ x, x ∈ w' ↔ x = i ∨ x ∈ w)
    (h : Spread V X U v L t O D w) : Spread V X U v L t O D w' := by
  have hX := S.index_mem
  have hU := S.open_mem
  have hR := T.mem
  have h1 := aleph1In_mem (M := V)
  have hT := tuples_mem hX (fin_mem hX hv)
  have hTw := tuples_mem hX (fin_mem hX hw)
  have hTw' := tuples_mem hX (fin_mem hX hw')
  have hF := b3FinSubsetsIn_mem (M := V) hD
  have hF1 := b3FinSubsetsIn_mem (M := V) h1
  have htt := hLs ht
  have htV := trans hL ht
  have hiX := fin_sub hX hv hi
  have hiV := trans hX hiX
  have hti := tuple_apply_mem htt hi
  have htiV := trans h1 hti
  have hwd := S.definable_within
  have hw'v : w' ⊆ v := fun x hx ↦ ((hwi x).mp hx).elim (fun h ↦ h ▸ hi) fun h ↦ hwv h
  have hiw' : i ∈ w' := (hwi i).mpr (.inl rfl)
  intro o₀ ho₀ hto₀
  by_contra! hno
  have ho₀V := trans hT ho₀
  -- for each number a finite set of late boxes and a neighbourhood
  obtain ⟨H, hH, hHf, hHP⟩ := exists_selector_of_definable h1 hF (P := fun η a ↦ (∀ b ∈ a, η ∈ b) ∧
    ∃ e ∈ tuples V X w', Within V X U t ∅ e ∧ ∀ x ∈ L, Within V X U x ∅ o₀ → Within V X U x ∅ e →
      ∃ b ∈ a, ∃ q ∈ tuples V X v, ZFSet.pair b q ∈ O ∧ Within V X U x ∅ q)
        (by have := empty_mem V; zfdef [hwd]) fun η hη ↦ by
          obtain ⟨a, ha, h2, e, he, h3, h4⟩ := hno η hη
          exact ⟨a, ha, h2, e, he, h3, h4⟩
  obtain ⟨E, hE, hEf, hEP⟩ := exists_selector_of_definable h1 hTw' (P := fun η e ↦
    Within V X U t ∅ e ∧ ∀ x ∈ L, Within V X U x ∅ o₀ → Within V X U x ∅ e →
      ∃ a ∈ b3FinSubsetsIn V D, ZFSet.pair η a ∈ H ∧
        ∃ b ∈ a, ∃ q ∈ tuples V X v, ZFSet.pair b q ∈ O ∧ Within V X U x ∅ q)
        (by have := empty_mem V; zfdef [hwd]) fun η hη ↦ by
          obtain ⟨-, e, he, h3, h4⟩ := hHP η hη
          exact ⟨e, he, h3, fun x hx h5 h6 ↦ ⟨_, apply_mem_codomain hHf hη, mem_of_func hHf hη,
            h4 x hx h5 h6⟩⟩
  obtain ⟨g, hg, hgf, hgP⟩ := exists_selector_of_definable h1 h1 (P := fun η γ ↦
    ∀ e ∈ tuples V X w', ZFSet.pair η e ∈ E → ZFSet.pair i γ ∈ e) (by zfdef) fun η hη ↦ by
      have he := apply_mem_codomain hEf hη
      refine ⟨_, tuple_apply_mem he hiw', fun e' _ h' ↦ ?_⟩
      rw [((pair_mem_func hEf).mp h').2]
      exact (pair_mem_tuple he).mpr ⟨hiw', rfl⟩
  have hgE {η} (hη : η ∈ aleph1In V) : apply g η = apply (apply E η) i :=
    ((pair_mem_tuple (apply_mem_codomain hEf hη)).mp
      (hgP η hη _ (apply_mem_codomain hEf hη) (mem_of_func hEf hη))).2
  have hgt {η} (hη : η ∈ aleph1In V) : At U i (apply g η) (apply t i) :=
    hgE hη ▸ (within_iff hX hv hw'v htt (apply_mem_codomain hEf hη)).mp (hEP η hη).1 i hiw'
  obtain ⟨d, hd, hdf, hdP⟩ := exists_selector_of_definable h1 h1 (P := fun η δ ↦
    ZFSet.pair i (ZFSet.pair δ (apply t i)) ∈ U ∧ ∀ γ ∈ aleph1In V, ZFSet.pair η γ ∈ g →
      ZFSet.pair i (ZFSet.pair δ γ) ∈ R) (by zfdef) fun η hη ↦ by
        obtain ⟨δ, hδ, h2, h3⟩ := T.regular i hiX _ hti _ (apply_mem_codomain hgf hη) (hgt hη)
        exact ⟨δ, hδ, h2, fun γ _ hγ ↦ ((pair_mem_func hgf).mp hγ).2 ▸ h3⟩
  -- numbers which are closed under the bounds
  have h0V := empty_mem V
  let B (o η : ZFSet.{u}) : Prop := ∀ a ∈ b3FinSubsetsIn V D, (∀ b ∈ a, η ∈ b) →
    ∀ e ∈ tuples V X w, Within V X U t ∅ e → ∃ x ∈ L, Within V X U x ∅ o ∧ Within V X U x ∅ e ∧
      ∀ b ∈ a, ∀ q ∈ tuples V X v, ZFSet.pair b q ∈ O → ¬ Within V X U x ∅ q
  have hB : Definable2 V B := by unfold B; zfdef [hwd]
  let N (c o : ZFSet.{u}) : Prop := (∀ x ∈ L, Within V X U x ∅ o → Within V X U x ∅ o₀) ∧
    ∀ a ∈ c, ∀ δ ∈ aleph1In V, ZFSet.pair a δ ∈ d → ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ o →
      ∀ y ∈ aleph1In V, ZFSet.pair i (ZFSet.pair γ y) ∈ U → ZFSet.pair i (ZFSet.pair δ y) ∈ U
  have hN : Definable2 V N := by unfold N; zfdef [hwd]
  obtain ⟨C, hC, hC1, hCu, hCc⟩ := exists_closure_points (V := V) (Q := fun c η ↦
    ∃ o ∈ tuples V X v, N c o ∧ B o η) (by zfdef [hB, hN]) fun c hc ↦ by
      obtain ⟨hc1, hcf⟩ := (mem_finSubsetsIn_iff h1).mp hc
      obtain ⟨θ, hθ, h2, h3⟩ := S.exists_common hiX hti hcf (F := apply d) fun b hb ↦
        ⟨apply_mem_codomain hdf (hc1 hb), (hdP b (hc1 hb)).1⟩
      rw [within_iff hX hv (fun _ h ↦ h) htt ho₀] at hto₀
      obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun j β ↦ At U j β (apply t j) ∧
        ∀ y ∈ aleph1In V, At U j β y → At U j (apply o₀ j) y ∧ (j = i → At U i θ y))
          fun j hj ↦ by
            by_cases hji : j = i
            · subst hji
              obtain ⟨β, hβ, h4, h5⟩ := S.inter j hiX _ hti _ (tuple_apply_mem ho₀ hj) θ hθ
                (hto₀ j hj) h2
              exact ⟨β, hβ, h4, fun y hy h ↦ ⟨(h5 y hy h).1, fun _ ↦ (h5 y hy h).2⟩⟩
            · exact ⟨_, tuple_apply_mem ho₀ hj, hto₀ j hj, fun y _ h ↦
                ⟨h, fun h ↦ (hji h).elim⟩⟩
      obtain ⟨η, hη, hηB⟩ := h o ho
        ((within_iff hX hv (fun _ h ↦ h) htt ho).mpr fun j hj ↦ (hoP j hj).1)
      refine ⟨η, hη, o, ho, ⟨fun x hx hxo ↦ ?_, fun a ha δ _ hδ γ _ hγ y hy hyγ ↦ ?_⟩, hηB⟩
      · have hxt := hLs hx
        rw [within_iff hX hv (fun _ h ↦ h) hxt ho] at hxo
        exact (within_iff hX hv (fun _ h ↦ h) hxt ho₀).mpr fun j hj ↦
          ((hoP j hj).2 _ (tuple_apply_mem hxt hj) (hxo j hj)).1
      · rw [((pair_mem_func hdf).mp hδ).2]
        rw [((pair_mem_tuple ho).mp hγ).2] at hyγ
        exact h3 y hy (((hoP i hi).2 y hy hyγ).2 rfl) a ha
  refine T.tight i hiX _ hti C hC hC1 hCu d hd hdf g hg hgf (fun c hc ↦ ?_) fun a ha b hb hab ↦ ?_
  · have hc1 := hC1 hc
    exact ⟨(hdP c hc1).1, hgt hc1,
      (hdP c hc1).2 _ (apply_mem_codomain hgf hc1) (mem_of_func hgf hc1)⟩
  obtain ⟨haC, haf⟩ := (mem_finSubsetsIn_iff hC).mp ha
  obtain ⟨hbC, hbf⟩ := (mem_finSubsetsIn_iff hC).mp hb
  have ha1 : a ∈ b3FinSubsetsIn V (aleph1In V) :=
    (mem_finSubsetsIn_iff h1).mpr ⟨fun _ h ↦ hC1 (haC h), haf⟩
  by_cases hne : ∃ x, x ∈ b
  swap
  · exact ⟨_, hti, fun c hc ↦ (hdP c (hC1 (haC hc))).1, fun c hc ↦ (hne ⟨c, hc⟩).elim⟩
  obtain ⟨b₀, hb₀, hbm⟩ := exists_least (fun _ h ↦ hC1 (hbC h)) hbf hne
  obtain ⟨η, hη, o, ho, ⟨hoo, hod⟩, hoB⟩ := hCc b₀ (hbC hb₀) a ha1 fun x hx ↦ hab x hx b₀ hb₀
  -- all late boxes together, and a common neighbourhood
  have hbH {c} (hc : c ∈ b) := (mem_finSubsetsIn_iff hD).mp (apply_mem_codomain hHf (hC1 (hbC hc)))
  obtain ⟨q, hq, hqm⟩ : ∃ q ∈ b3FinSubsetsIn V D, ∀ x, x ∈ q ↔ ∃ c ∈ b, x ∈ apply H c := by
    let q := ZFSet.sep (fun x ↦ ∃ c ∈ b, x ∈ apply H c) D
    have hm (x) : x ∈ q ↔ ∃ c ∈ b, x ∈ apply H c :=
      ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨c, hc, hx⟩ ↦ (hbH hc).1 hx)
    refine ⟨q, (mem_finSubsetsIn_iff hD).mpr ⟨ZFSet.sep_subset,
      (hbf.biUnion fun c hc ↦ (hbH hc).2).subset fun x hx ↦ ?_⟩, hm⟩
    obtain ⟨c, hc, hx⟩ := (hm x).mp hx
    exact Set.mem_biUnion hc hx
  obtain ⟨e, he, heP⟩ := exists_tuple hX hw (P := fun j β ↦ At U j β (apply t j) ∧
    ∀ y ∈ aleph1In V, At U j β y → ∀ c ∈ {c | c ∈ b}, At U j (apply (apply E c) j) y)
      fun j hj ↦ by
        have hj' := (hwi j).mpr (.inr hj)
        obtain ⟨β, hβ, h2, h3⟩ := S.exists_common (fin_sub hX hw hj) (tuple_apply_mem htt (hwv hj))
          hbf (F := fun c ↦ apply (apply E c) j) fun c hc ↦ by
            have hc1 := hC1 (hbC hc)
            have hEc := apply_mem_codomain hEf hc1
            exact ⟨tuple_apply_mem hEc hj',
              (within_iff hX hv hw'v htt hEc).mp (hEP c hc1).1 j hj'⟩
        exact ⟨β, hβ, h2, h3⟩
  obtain ⟨x, hx, hxo, hxe, hxq⟩ := hoB q hq (fun c hc ↦ by
    obtain ⟨c', hc', hc⟩ := (hqm c).mp hc
    have hc'1 := hC1 (hbC hc')
    have h2 := (hHP c' hc'1).1 c hc
    have h3 := (isOrdinal_aleph1In.mem (hD1 ((hbH hc').1 hc))).isTransitive
    rcases hbm c' hc' with rfl | h4
    exacts [h3.mem_trans hη h2, h3.mem_trans
      ((isOrdinal_aleph1In.mem hc'1).isTransitive.mem_trans hη h4) h2]) e he
        ((within_iff hX hv hwv htt he).mpr fun j hj ↦ (heP j hj).1)
  have hxt := hLs hx
  have hxi := tuple_apply_mem hxt hi
  have hoi := (within_iff hX hv (fun _ h ↦ h) hxt ho).mp hxo i hi
  rw [within_iff hX hv hwv hxt he] at hxe
  refine ⟨_, hxi, fun c hc ↦ ?_, fun c hc hxc ↦ ?_⟩
  · have hc1 := hC1 (haC hc)
    exact hod c hc _ (apply_mem_codomain hdf hc1) (mem_of_func hdf hc1) _ (tuple_apply_mem ho hi)
      ((pair_mem_tuple ho).mpr ⟨hi, rfl⟩) _ hxi hoi
  · have hc1 := hC1 (hbC hc)
    have hEc := apply_mem_codomain hEf hc1
    obtain ⟨a', -, ha', b', hb', q', hq', hbq, hxq'⟩ := (hEP c hc1).2 x hx (hoo x hx hxo)
      ((within_iff hX hv hw'v hxt hEc).mpr fun j hj ↦ by
        rcases (hwi j).mp hj with rfl | hj
        · exact hgE hc1 ▸ hxc
        · exact (heP j hj).2 _ (tuple_apply_mem hxt (hwv hj)) (hxe j hj) c hc)
    rw [((pair_mem_func hHf).mp ha').2] at hb'
    exact hxq b' ((hqm b').mpr ⟨c, hc, hb'⟩) q' hq' hbq hxq'

/-- **Countable local pi-bases.** If the spaces have no uncountable free systems of basic sets, then
each subset of a finite product has a countable local pi-base at each of its points. -/
theorem local_pibase (hv : v ∈ b3FinSubsetsIn V X) (hL : L ∈ V) (hLs : L ⊆ tuples V X v)
    (ht : t ∈ L) : ∃ P ∈ V, P ⊆ tuples V X v ∧ IsCountableIn V P ∧
      (∀ p ∈ P, ∃ s ∈ L, Within V X U s ∅ p) ∧
      ∀ o ∈ tuples V X v, Within V X U t ∅ o → ∃ p ∈ P, ∀ s ∈ L, Within V X U s ∅ p →
        Within V X U s ∅ o := by
  by_contra! hno
  have hX := S.index_mem
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  obtain ⟨O, hO, D, hD, hOf, hD1, hDu, hOt, h⟩ := T.exists_spread S hv hL hLs ht hno
  obtain ⟨w, hw, hwm, hwS⟩ : ∃ w ∈ b3FinSubsetsIn V X, (∀ x, x ∈ w ↔ x ∈ {x | x ∈ v}) ∧
      Spread V X U v L t O D w := by
    refine hvf.induction_on_subset (motive := fun s _ ↦ ∃ w ∈ b3FinSubsetsIn V X,
      (∀ x, x ∈ w ↔ x ∈ s) ∧ Spread V X U v L t O D w) _ ⟨∅, ?_, fun x ↦ by simp, h⟩ ?_
    · exact (mem_finSubsetsIn_iff hX).mpr ⟨ZFSet.empty_subset _, by simp⟩
    · rintro i s hi hs - ⟨w, hw, hwm, hwS⟩
      obtain ⟨hwX, hwf⟩ := (mem_finSubsetsIn_iff hX).mp hw
      have hm (x) : x ∈ insert i w ↔ x = i ∨ x ∈ w := ZFSet.mem_insert_iff
      have hw' : insert i w ∈ b3FinSubsetsIn V X := (mem_finSubsetsIn_iff hX).mpr
        ⟨fun x hx ↦ ((hm x).mp hx).elim (fun h ↦ h ▸ hvX hi) (hwX ·),
          (hwf.insert i).subset fun x hx ↦ (hm x).mp hx⟩
      exact ⟨_, hw', fun x ↦ (hm x).trans (or_congr_right (hwm x)),
        T.spread_insert S hv hL hLs ht hO hD hD1 hw (fun x hx ↦ hs ((hwm x).mp hx)) hw' hi hm
          hwS⟩
  obtain rfl : w = v := ZFSet.ext hwm
  have htt := hLs ht
  obtain ⟨o, ho, hto⟩ := exists_tuple hX hv (P := fun i β ↦ At U i β (apply t i)) fun i hi ↦
    S.cover i (hvX hi) _ (tuple_apply_mem htt hi)
  obtain ⟨η, hη, h2⟩ := hwS o ho ((within_iff hX hv (fun _ h ↦ h) htt ho).mpr hto)
  obtain ⟨b, hb, hηb⟩ := hDu η hη
  have hb1 := hD1 hb
  have hOb := apply_mem_codomain hOf hb1
  obtain ⟨x, -, -, h3, h4⟩ := h2 {b} ((mem_finSubsetsIn_iff hD).mpr
    ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hb, (Set.finite_singleton b).subset fun x hx ↦
      ZFSet.mem_singleton.mp hx⟩) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hηb) _ hOb (hOt b hb1)
  exact h4 b (ZFSet.mem_singleton.mpr rfl) _ hOb (mem_of_func hOf hb1) h3

end TightBase

end TopologyByExample.Forcing.SpacePromise
