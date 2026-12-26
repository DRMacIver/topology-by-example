/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessKept.Steps
public import TopologyByExample.Forcing.CanjarQSet.Stage
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CanjarQSet.Coding
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import all TopologyByExample.Forcing.CanjarIteration.Ultrafilter
import all TopologyByExample.Forcing.CanjarQSet.Stage

/-!
# Locally compatible stages given by ultrafilters

A condition is a finite set of natural numbers, its stem, together with a member of an ultrafilter,
and the stem is extended by elements of that member. This poset is locally compatible: for a
condition with the stem `s` below a condition with the stem `t` consider the conditions `(t, A)`
with `s \ t ⊆ A`. So under the continuum hypothesis a family which is unbounded with labels admits a
locally compatible stage, and this is a first-order property of the stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- A labelled stage which is locally compatible, where the neighbourhoods are indexed by pairs of
finite sets. -/
@[expose] def CompatibleStage (N : Set ZFSet.{u}) (O B' B Z F R : ZFSet.{u}) : Prop :=
  LabelledStage N O B' B Z F R ∧ ∃ V ∈ N, LocallyCompatible O R (ZFSet.prod F F) V

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B Z F S U : ZFSet.{u}}

/-- The order of pairs of a stem and a member of the ultrafilter is a stage. -/
private theorem Order.labelledStage {e R : ZFSet.{u}} (h : Order N S U e R)
    (hU : Preserving N (aleph1In N) B Z F S U)
    (hinc : Increasing (aleph1In N) B) (hB : B ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hS : S ∈ N)
    (hSc : IsCountableIn N S) (hSf : ∀ t, t ∈ S ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t}) :
    LabelledStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B Z F R := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hUN := hU.mem
  have he := h.enum
  have hef := h.surj.1
  have hR := h.rel
  have hget := h.get
  have hput {s : ZFSet.{u}} (hs : s ∈ S) {A : ZFSet.{u}} (hA : A ∈ U) := h.put hs hA
  have hRiff {η ξ t A' s A : ZFSet.{u}} := h.iff η ξ t A' s A
  have hsame {η ξ s A' A : ZFSet.{u}} := h.same (η := η) (ξ := ξ) (s := s) (A' := A') (A := A)
  have hrefl := h.refl
  have htrans := h.trans
  have hsubI {A A' : ZFSet.{u}} : A ∩ A' ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hsubI' {A A' : ZFSet.{u}} : A ∩ A' ⊆ A' := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hO {ξ s A : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) :
      ξ ∈ aleph1In N ∧ s ∈ S ∧ A ∈ U := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hef.1 h)
    exact ⟨h₁, ZFSet.pair_mem_prod.mp h₂⟩
  have he0 := h.root
  have huniq {ξ s A t A' : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e)
      (h' : ZFSet.pair ξ (ZFSet.pair t A') ∈ e) : s = t ∧ A = A' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h')
  refine ⟨⟨hrefl, ?_, htrans, ?_, ?_, ?_, ?_⟩,
    hU.keep_order h hinc hB hZ hF hS hSc hSf⟩
  · rintro ξ hξ _ - rfl
    obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
    exact (hRiff h he0).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun k hk ↦ .inr (((hSf s).mp hs).1 hk), hU.subset A hA⟩
  · obtain ⟨j, hj, hjf, hji⟩ := hSc
    refine ⟨ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ k ∈ ZFSet.omega, p = ZFSet.pair ξ k ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair s k ∈ j)
      (ZFSet.prod (aleph1In N) ZFSet.omega), ?_, fun ξ hξ ↦ ?_, fun k hk ξ hξ η hη h h' ↦ ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
      obtain ⟨k, hk, -⟩ := hjf.2 s hs
      have hkω := (ZFSet.pair_mem_prod.mp (hjf.1 hk)).2
      exact ⟨k, hkω, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hkω⟩, ξ, hξ, k, hkω, rfl,
        s, hs, A, hA, h, hk⟩⟩
    · obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨-, _, _, _, _, hp, t, ht, A', hA', htA, htk⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := hji s hs t ht _ hk hsk htk
      obtain ⟨ζ, hζ, hζe⟩ := hput hs (hU.inter A hA A' hA')
      exact ⟨ζ, hζ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hk⟩, ζ, hζ, _, hk, rfl, s, hs,
        _, hU.inter A hA A' hA', hζe, hsk⟩, hsame hζe hsA hsubI, hsame hζe htA hsubI'⟩
  · intro D hD hdense
    refine ⟨∅, h0, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨η, hη, hηξ, v, hv, hvD⟩ := hdense ξ hξ m hm
    exact ⟨m, hm, fun _ h ↦ h, η, hη, v, hv, hvD, ZFSet.pair_mem_prod.mpr
      ⟨h0, ZFSet.pair_mem_prod.mpr ⟨hm, hv⟩⟩, η, hη, hrefl η hη, hηξ⟩
  · let f := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ a ∈ ZFSet.omega, p = ZFSet.pair ξ a ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ a ∈ s)
      (ZFSet.prod (aleph1In N) ZFSet.omega)
    have hf {ξ s A a} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) (ha : a ∈ ZFSet.omega) :
        ZFSet.pair ξ a ∈ f ↔ a ∈ s := by
      constructor
      · intro hp
        obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := huniq h hsA
        exact hsk
      · exact fun he ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO h).1, ha⟩, ξ, (hO h).1, a,
          ha, rfl, s, (hO h).2.1, A, (hO h).2.2, h, he⟩
    refine ⟨f, ?_, ?_, ?_, ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · intro ξ hξ η hη h a ha hξa
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨t, ht, A', hA', ht'⟩ := hget η hη
      exact (hf ht' ha).mpr (((hRiff ht' hs').mp h).1 ((hf hs' ha).mp hξa))
    · intro ξ hξ n hn
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨a, ha, hna⟩ := hU.unbounded A hA n hn
      have haω := hU.subset A hA ha
      have haS : ({a} : ZFSet.{u}) ∈ S := (hSf _).mpr ⟨fun z hz ↦
        ZFSet.mem_singleton.mp hz ▸ haω, (Set.finite_singleton a).subset fun z hz ↦
          ZFSet.mem_singleton.mp hz⟩
      obtain ⟨η, hη, hηe⟩ := hput (finite_union hSf hs haS) hA
      exact ⟨η, hη, (hRiff hηe hs').mpr ⟨fun k hk ↦ ZFSet.mem_union.mpr (.inl hk), fun k hk ↦
        (ZFSet.mem_union.mp hk).imp_right fun h ↦ by rwa [ZFSet.mem_singleton.mp h],
          fun _ h ↦ h⟩, a,
          haω, hna, (hf hηe haω).mpr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))⟩
    · intro Y hY hYω ξ hξ
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨k, hk, hkb⟩ : ∃ k ∈ ZFSet.omega.{u}, ∀ a ∈ s, a ∈ k := by
        obtain ⟨hsω, hsf⟩ := (hSf s).mp hs
        obtain ⟨m, hm⟩ := (hsf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hsω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      -- Beyond the stem all later elements lie in the second coordinate.
      have hlate {A' η} (hη : ZFSet.pair η (ZFSet.pair s A') ∈ e) :
          ∀ ζ ∈ aleph1In N, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega, k ⊆ a →
            ZFSet.pair ζ a ∈ f → a ∈ A' := by
        intro ζ hζ hζη a ha hka haf
        obtain ⟨t, ht, A'', _, ht'⟩ := hget ζ hζ
        refine (((hRiff ht' hη).mp hζη).2.1 a ((hf ht' ha).mp haf)).resolve_left fun h ↦ ?_
        exact ZFSet.mem_irrefl _ (hka (hkb a h))
      rcases hU.dichotomy Y hY hYω with h | h
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA Y h)
        exact ⟨η, hη, hsame hηe hs' hsubI, k, hk, .inl
          fun ζ hζ hr a ha hka haf ↦ hsubI' (hlate hηe ζ hζ hr a ha hka haf)⟩
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA _ h)
        exact ⟨η, hη, hsame hηe hs' hsubI, k, hk, .inr
          fun ζ hζ hr a ha hka haf ↦ (ZFSet.mem_sdiff.mp
            (hsubI' (hlate hηe ζ hζ hr a ha hka haf))).2⟩
  · have hQ : ({∅} : ZFSet.{u}) ∈ N := singleton_mem (empty_mem N)
    refine ⟨ZFSet.prod (aleph1In N) {∅}, prod_mem h1 hQ, fun _ _ _ _ _ s hs t ht _ _ ↦ ?_,
      fun T _ hT ξ hξ ↦ ?_⟩
    · rw [ZFSet.mem_singleton.mp hs]
      exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    · obtain ⟨t, ht, -, htT⟩ := hT ∅ (ZFSet.mem_singleton.mpr rfl)
      exact ⟨ξ, hξ, hrefl ξ hξ, t, ht, ZFSet.pair_mem_prod.mpr ⟨hξ, ht⟩, htT⟩

/-- The order of pairs of a stem and a member of the ultrafilter is locally compatible. -/
private theorem Order.locallyCompatible {e R : ZFSet.{u}} (h : Order N S U e R)
    (hUN : U ∈ N) (hS : S ∈ N) (hinter : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) :
    ∃ V ∈ N, LocallyCompatible (aleph1In N) R (ZFSet.prod S S) V := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have he := h.enum
  let V := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ t ∈ S, ∃ s ∈ S,
    p = ZFSet.pair ξ (ZFSet.pair t s) ∧ ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair t A) ∈ e ∧
      ∀ k ∈ s, k ∈ t ∨ k ∈ A) (ZFSet.prod (aleph1In N) (ZFSet.prod S S))
  have hV {ξ t s : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (ht : t ∈ S) (hs : s ∈ S) :
      ZFSet.pair ξ (ZFSet.pair t s) ∈ V ↔
        ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair t A) ∈ e ∧ ∀ k ∈ s, k ∈ t ∨ k ∈ A := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr
      ⟨ht, hs⟩⟩, ξ, hξ, t, ht, s, hs, rfl, h⟩⟩
    rintro ⟨-, ξ', _, t', _, s', _, hp, h⟩
    obtain ⟨e1, hp⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨e2, e3⟩ := ZFSet.pair_inj.mp hp
    rwa [e1, e2, e3]
  refine ⟨V, ?_, fun ζ hζ η hη hζη ↦ ?_⟩
  · refine sep_mem' (prod_mem h1 (prod_mem hS hS)) ?_
    definable_terms
  obtain ⟨s, hs, A, hA, hζe⟩ := h.get ζ hζ
  obtain ⟨t, ht, A', hA', hηe⟩ := h.get η hη
  obtain ⟨hts, hsA, -⟩ := (h.iff _ _ _ _ _ _ hζe hηe).mp hζη
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, (hV hη ht hs).mpr ⟨A', hA', hηe, hsA⟩,
    fun ξ hξ hξV ↦ ?_⟩
  obtain ⟨A'', hA'', hξe, hsA''⟩ := (hV hξ ht hs).mp hξV
  obtain ⟨ρ, hρ, hρe⟩ := h.put hs (hinter A hA A'' hA'')
  exact ⟨ρ, hρ, h.same hρe hζe fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    (h.iff _ _ _ _ _ _ hρe hξe).mpr ⟨hts, hsA'', fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩⟩

/-- An ultrafilter that keeps the family unbounded with labels gives a locally compatible stage. -/
theorem Preserving.exists_compatibleStage (hU : Preserving N (aleph1In N) B Z F F U)
    (hch : CHIn N) (hinc : Increasing (aleph1In N) B) (hB : B ∈ N) (hZ : Z ∈ N) (hF : F ∈ N)
    (hFc : IsCountableIn N F) (hFf : ∀ t, t ∈ F ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t}) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ CompatibleStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B Z F R := by
  have h0 : (∅ : ZFSet.{u}) ∈ F := (hFf ∅).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨e, R, h⟩ := hU.exists_order hch hF hFc h0
  exact ⟨R, h.rel, h.sub, h.labelledStage hU hinc hB hZ hF hF hFc hFf,
    h.locallyCompatible hU.mem hF hU.inter⟩

/-- In a model of the continuum hypothesis, a family which is unbounded with labels in a smaller
model admits a locally compatible stage. -/
theorem exists_compatibleStage {N₀ N : Set ZFSet.{u}} [TransitiveModel N₀] [TransitiveModel N]
    (hN : N₀ ⊆ N) (hch : CHIn N) {B : ZFSet.{u}} (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B)
    (hmono : ∀ ξ n k v, k ∈ ZFSet.omega → n ⊆ k → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair k v) ∈ B)
    (hu : LabelledUnbounded N (aleph1In N) B (powersetIn N₀ ZFSet.omega)
      (b3FinSubsetsIn N₀ ZFSet.omega)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ CompatibleStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B (powersetIn N₀ ZFSet.omega)
        (b3FinSubsetsIn N₀ ZFSet.omega) R := by
  have hω₀ : ZFSet.omega.{u} ∈ N₀ := omega_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF₀ := b3FinSubsetsIn_mem hω₀
  have hF := hN hF₀
  have hZ := hN (powersetIn_mem hω₀)
  have hFc : IsCountableIn N (b3FinSubsetsIn N₀ ZFSet.omega.{u}) :=
    (b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega).in_larger_model hN
  have hX := prod_mem hF (prod_mem hω (prod_mem hω hF))
  obtain ⟨C, hC, hcodes⟩ := exists_enumeration hch hX (isCountableIn_prod hF
    (prod_mem hω (prod_mem hω hF)) hFc (isCountableIn_prod hω (prod_mem hω hF)
      isCountableIn_omega (isCountableIn_prod hω hF isCountableIn_omega hFc)))
  obtain ⟨p, hp⟩ := exists_sections hN
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N₀ ZFSet.omega :=
    (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  have hfin (t : ZFSet.{u}) : t ∈ b3FinSubsetsIn N₀ ZFSet.omega ↔
      t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t} := mem_finSubsetsIn_iff hω₀
  let d : Frame.{u} := ⟨aleph1In N, B, powersetIn N₀ ZFSet.omega, b3FinSubsetsIn N₀ ZFSet.omega,
    b3FinSubsetsIn N₀ ZFSet.omega, C, p⟩
  have hd : d.In N :=
    { index := rfl
      B := hB
      Z := hZ
      F := hF
      S := hF
      C := hC
      p := hp
      zero_finite := empty_mem_finSubsetsIn hω₀
      zero_label := h0
      union := fun U hU V hV ↦ by
        obtain ⟨hU, hU'⟩ := (hfin U).mp hU
        obtain ⟨hV, hV'⟩ := (hfin V).mp hV
        exact (hfin _).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hU ·) (hV ·),
          (hU'.union hV').subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
      finite := hfin
      codes := hcodes
      increasing := hinc
      unbounded := hu
      down := hdown
      mono := hmono }
  have hPω := powersetIn_mem hω
  obtain ⟨U, hU⟩ := hd.exists_preserving hch (hasSurjectionIn_trans h1 hPω hZ
    (chIn_iff_hasSurjectionIn.mp hch) (hasSurjectionIn_of_hasInjectionIn hZ hPω h0
      (hasInjectionIn_of_subset hZ fun x hx ↦ by
        obtain ⟨hx, hxω⟩ := (mem_powersetIn hω₀).mp hx
        exact (mem_powersetIn hω).mpr ⟨hN hx, hxω⟩)))
  exact hU.exists_compatibleStage hch hinc hB hZ hF hFc hfin

/-- The statement that a relation is locally compatible. The variables are the length, the relation
and the index set. -/
private theorem pure_compatible : PureFormula.{u} (fun T ρ ↦
    ∃ V ∈ T, ∀ ζ ∈ ρ 0, ∀ η ∈ ρ 0, ZFSet.pair ζ η ∈ ρ 1 → ∃ i ∈ ρ 2, ZFSet.pair η i ∈ V ∧
      ∀ ξ ∈ ρ 0, ZFSet.pair ξ i ∈ V → ∃ r ∈ ρ 0, ZFSet.pair r ζ ∈ ρ 1 ∧
        ZFSet.pair r ξ ∈ ρ 1) := by
  pure_terms

/-- The code of the parameters, with the index set for the neighbourhoods. -/
@[expose] noncomputable def compatibleParams (B' B Z F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.prod F F) (params B' B Z F)

/-- There is a first-order property, uniform in the model, which says that a relation is locally
compatible and is a stage if the family is unbounded with labels. -/
theorem exists_compatibleProperty : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (T : Set ZFSet.{u}) [TransitiveModel T] (R O B' B Z F : ZFSet.{u}), B' ∈ T → B ∈ T →
      Z ∈ T → F ∈ T → (Φ T (FSBook.env R O (compatibleParams B' B Z F)) ↔
        (LabelledUnbounded T O B Z F → LabelledStage T O B' B Z F R) ∧
          ∃ V ∈ T, LocallyCompatible O R (ZFSet.prod F F) V) := by
  obtain ⟨Φ, hΦ, h⟩ := exists_property.{u}
  -- the variables are `J, p, R, O, (J, p)`
  have h1 := hΦ.reindex (fun | 0 => 2 | 1 => 3 | _ => 1)
  have h2 := pure_compatible.{u}.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)
  refine ⟨_, ((PureDelta0.isPair 0 1 4).toPureFormula.and (h1.and h2)).ex.ex,
    fun T _ R O B' B Z F hB' hB hZ hF ↦ ?_⟩
  constructor
  · rintro ⟨p, -, J, -, e, h1, h2⟩
    change compatibleParams B' B Z F = ZFSet.pair J p at e
    obtain ⟨eJ, ep⟩ := ZFSet.pair_inj.mp e
    subst eJ ep
    refine ⟨(h T R O B' B Z F hB' hB hZ hF).mp ?_, h2⟩
    convert h1 using 1
    funext i
    rcases i with _ | _ | i <;> rfl
  · rintro ⟨h1, h2⟩
    have hp : params B' B Z F ∈ T := pair_mem omega_mem (pair_mem (singleton_mem (empty_mem _))
      (pair_mem hB' (pair_mem hB (pair_mem hZ hF))))
    refine ⟨_, hp, _, prod_mem hF hF, rfl, ?_, h2⟩
    convert (h T R O B' B Z F hB' hB hZ hF).mpr h1 using 1
    funext i
    rcases i with _ | _ | i <;> rfl

end TopologyByExample.Forcing.CanjarQSet
