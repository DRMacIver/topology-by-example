/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Filtration
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Layer030
import TopologyByExample.Forcing.Miller.ReflectBound

/-!
# Filtrations of the stages of an iteration

Consider an iteration with finite supports of length `ω₂` of posets with the countable chain
condition over `M`, and a stage `α < ω₂` of uncountable cofinality.

* `exists_cofinal_stages`: if the stages with a definable property are cofinal in `α`, then an
  increasing sequence of length `ω₁` in `M` of such stages is cofinal in `α`.
* `filtration_stage`: the extensions by the stages of such a sequence filter the extension by the
  stage `α`, if this contains a Cohen real over each of them. The parts of a subset of `ω₁ × ω` are
  captured since a nice name uses, for each countable ordinal `ξ`, only countably many conditions
  with finite supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.MillerReflect Forcing.OCAZFC
  Forcing.PartitionForcing IndependentSplitting

/-- The function `m` is an increasing sequence of length `ω₁` which is cofinal in `α`. -/
structure CofinalSeq (M : Set ZFSet.{u}) [TransitiveModel M] (α m : ZFSet.{u}) : Prop where
  /-- The sequence belongs to the model. -/
  mem : m ∈ M
  /-- The sequence has values in `α`. -/
  func : ZFSet.IsFunc (aleph1In M) α m
  /-- The sequence is increasing. -/
  lt : ∀ ε ∈ aleph1In M, ∀ δ ∈ ε, apply m δ ∈ apply m ε
  /-- The sequence is cofinal. -/
  cofinal : ∀ β ∈ α, ∃ ε ∈ aleph1In M, β ∈ apply m ε

/-- If the elements of `α < ω₂` with a definable property are cofinal, then some increasing cofinal
sequence of length `ω₁` consists of them. -/
theorem exists_cofinal_stages {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M) (hb : CountablyBounded M α) {P : ZFSet.{u} → Prop}
    (hP : Definable1 M P) (h : ∀ β ∈ α, ∃ μ ∈ α, β ∈ μ ∧ P μ) :
    ∃ m, CofinalSeq M α m ∧ ∀ ε ∈ aleph1In M, P (apply m ε) := by
  have h1 := aleph1In_mem (M := M)
  have h1o := isOrdinal_aleph1In (M := M)
  have hαM := trans aleph2In_mem hα
  have hαo := isOrdinal_aleph2In.mem hα
  obtain ⟨a₀, ha₀⟩ := countablyBounded_nonempty hb
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hαM h1 ha₀
    (hasInjectionIn_of_mem_cardSuccIn h1 hα)
  have hd : Definable3 M (fun ε r y ↦ P y ∧ (∀ δ ∈ ε, ∀ z ∈ α, ZFSet.pair δ z ∈ r → z ∈ y) ∧
      ∀ z ∈ α, ZFSet.pair ε z ∈ s → z ∈ y) := by zfdef [hP]
  obtain ⟨m, hm, hms⟩ := exists_ord_seq_of_step h1 h1o hαM ha₀ hd fun ε hε r hr hrf _ ↦ by
    have hεM := trans h1 hε
    obtain ⟨β, hβ, hrβ⟩ := hb (ran r) (ran_mem hr) (fun z hz ↦ by
      obtain ⟨δ, hδ⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hrf.1 hδ)).2)
      (hasInjectionIn_trans (ran_mem hr) hεM omega_mem (hasInjectionIn_ran_of_func hεM hr hrf)
        (isCountableIn_of_mem_aleph1In hε))
    obtain ⟨β', hβ', hsβ, -⟩ := h _ (apply_mem_codomain hsf hε)
    obtain ⟨μ, hμ, hβμ, hμP⟩ := h _ (union_mem_of_isOrdinal hαo hβ hβ')
    have hle (z) (hz : z ∈ β ∪ β') : z ∈ μ := (hαo.mem hμ).isTransitive _ hβμ hz
    refine ⟨μ, hμ, hμP, fun δ _ z _ hz ↦ hle z (ZFSet.mem_union.mpr (.inl
      (hrβ (mem_ran.mpr ⟨δ, hz⟩)))), fun z _ hz ↦ ?_⟩
    obtain rfl := (pair_mem_iff_apply hsf hε).mp hz
    exact hle _ (ZFSet.mem_union.mpr (.inr hsβ))
  obtain ⟨hm, hmf⟩ := (TransitiveModel.mem_funsIn h1 hαM).mp hm
  refine ⟨m, ⟨hm, hmf, fun ε hε δ hδ ↦ ?_, fun β hβ ↦ ?_⟩, fun ε hε ↦ (hms ε hε).1⟩
  · have hδ1 := h1o.isTransitive _ hε hδ
    exact (hms ε hε).2.1 δ hδ _ (apply_mem_codomain hmf hδ1) (mem_restrict.mpr
      ⟨(pair_mem_iff_apply hmf hδ1).mpr rfl, δ, hδ, _, rfl⟩)
  · obtain ⟨ε, hε, h2⟩ := hss β hβ
    exact ⟨ε, hε, (hms ε hε).2.2 β hβ h2⟩

theorem CofinalSeq.mono {M : Set ZFSet.{u}} [TransitiveModel M] {α m : ZFSet.{u}}
    (h : CofinalSeq M α m) (hα : α ∈ aleph2In M) {ε η : ZFSet.{u}} (hε : ε ∈ aleph1In M)
    (hη : η ∈ aleph1In M) (hs : ε ⊆ η) : apply m ε ⊆ apply m η := by
  have ho := isOrdinal_aleph1In (M := M)
  rcases (ho.mem hε).mem_trichotomous (ho.mem hη) with h1 | rfl | h1
  · exact ((isOrdinal_aleph2In.mem hα).mem (apply_mem_codomain h.func hη)).isTransitive _
      (h.lt η hη ε h1)
  · exact fun _ h ↦ h
  · exact (ZFSet.mem_irrefl _ (hs h1)).elim

section Stage

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G) {α β ν m D S : ZFSet.{u}}

open Classical in
private theorem trunc_mem (B : Book M) (ν : ZFSet.{u}) :
    B.Index (if ν ∈ aleph2In M.carrier then ν else ∅) := by
  split_ifs with h
  exacts [B.index_lt h, B.index_lt (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))]

open Classical in
/-- The extension by the stage `ν`, for all sets `ν` (the trivial one if `ν` is not a stage). -/
noncomputable def stage (hG : IsGeneric (B.poset B.index_top) G) (ν : ZFSet.{u}) :
    Set ZFSet.{u} := St hG (trunc_mem B ν)

noncomputable instance : TransitiveModel (stage hG ν) :=
  inferInstanceAs (TransitiveModel (St hG (trunc_mem B ν)))

theorem stage_eq (hν : ν ∈ aleph2In M.carrier) : stage hG ν = St hG (B.index_lt hν) := by
  have key (α β : ZFSet.{u}) (hα : B.Index α) (hβ : B.Index β) (h : α = β) :
      St hG hα = St hG hβ := by
    subst h
    rfl
  exact key _ _ _ _ (ite_eq_left hν)

/-- **Sets of a stage.** A subset `Y` of `D` belongs to the stage `ν` if and only if it is given by
a nice name with supports in `ν` and the generic set at a later stage `α`. -/
theorem mem_st_iff (hα : B.Index α) (hν : ν ∈ aleph2In M.carrier) (hs : ν ⊆ α)
    (hD : D ∈ M.carrier) {Y : ZFSet.{u}} (hY : Y ⊆ D) : Y ∈ St hG (B.index_lt hν) ↔
      ∃ τ ∈ ocaNames M.carrier D, SuppIn M.carrier τ ν ∧
        ∀ k ∈ D, k ∈ Y ↔ ∃ t ∈ apply τ k, t ∈ gs (G := G) hα := by
  have hνα := domain_mono hα (B.index_lt hν) hs
  have hνs := B.index_subset (B.index_lt hν)
  constructor
  · intro h
    obtain ⟨τ, hτ, hτs, rfl⟩ := exists_ocaNames_stage (B.index_lt hν) hνs
      (res_gen hG (B.index_lt hν)) hD h hY
    obtain ⟨-, hτf⟩ := (mem_ocaNames hD).mp hτ
    refine ⟨τ, hτ, fun k _ v _ hkv t ht ↦ ?_, fun k hk ↦ ?_⟩
    · have hk := (ZFSet.pair_mem_prod.mp (hτf.1 hkv)).1
      obtain rfl := (pair_mem_iff_apply hτf hk).mp hkv
      exact dom_subset (B.index_lt hν) (hτs k hk t ht)
    · rw [mem_ocaVal, and_iff_right hk]
      refine exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
      have h1 := hτs k hk t ht
      change t ∈ gs (G := G) (B.index_lt hν) ↔ _
      rw [mem_gs hG, mem_gs hG, and_iff_left h1, and_iff_left (hνα h1)]
  · rintro ⟨τ, hτ, hτs, h⟩
    have h1 : ocaVal D τ (gs (G := G) (B.index_lt hν)) ∈ St hG (B.index_lt hν) :=
      ocaVal_mem_extend (res_gen hG (B.index_lt hν)) hD ((mem_ocaNames hD).mp hτ).1
    suffices Y = ocaVal D τ (gs (G := G) (B.index_lt hν)) from this ▸ h1
    ext k
    rw [mem_ocaVal]
    refine ⟨fun hk ↦ ⟨hY hk, ?_⟩, fun ⟨hk, h2⟩ ↦ (h k hk).mpr ?_⟩
    · obtain ⟨t, ht, h2⟩ := (h k (hY hk)).mp hk
      exact ⟨t, ht, (mem_gs hG _).mpr ⟨((mem_gs hG _).mp h2).1,
        hτs.mem_fsDomain hD hτ hν (hY hk) ht⟩⟩
    · obtain ⟨t, ht, h2⟩ := h2
      obtain ⟨h3, h4⟩ := (mem_gs hG _).mp h2
      exact ⟨t, ht, (mem_gs hG _).mpr ⟨h3, hνα h4⟩⟩

/-- Membership of subsets of `D` in the stages is definable at all later stages. -/
theorem stage_def (hα : B.Index α) (hD : D ∈ M.carrier) :
    Definable2 (St hG hα) (fun ν x ↦ (ν ∈ aleph2In M.carrier ∧ ν ⊆ α ∧ x ⊆ D) ∧
      x ∈ stage hG ν) := by
  have hN := ground_subset hG hα
  have hT := hN (ocaNames_mem hD)
  have hKM := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M.carrier)))
  have hK := hN hKM
  have hs := gs_mem hG hα
  have hDN := hN hD
  have h2 := hN (aleph2In_mem (M := M.carrier))
  have hαN := hN (B.index_mem hα)
  have h : Definable2 (St hG hα) (fun ν x ↦ (ν ∈ aleph2In M.carrier ∧ ν ⊆ α ∧ x ⊆ D) ∧
      ∃ τ ∈ ocaNames M.carrier D,
        (∀ k ∈ D, ∀ v ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
          ZFSet.pair k v ∈ τ → ∀ t ∈ v, dom t ⊆ ν) ∧
        ∀ k ∈ D, k ∈ x ↔ ∃ v ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)),
          ZFSet.pair k v ∈ τ ∧ ∃ t ∈ v, t ∈ gs (G := G) hα) := by zfdef
  refine h.of_iff fun ν x ↦ and_congr_right fun ⟨hν, hνα, hx⟩ ↦ ?_
  rw [stage_eq hG hν, mem_st_iff hG hα hν hνα hD hx]
  refine exists_congr fun τ ↦ and_congr_right fun hτ ↦ ?_
  obtain ⟨-, hτf⟩ := (mem_ocaNames hD).mp hτ
  refine and_congr ⟨fun h k _ v _ hkv t ht ↦ ?_, fun h k hk v hv hkv t ht ↦
    h k (trans hD hk) v (trans hKM hv) hkv t ht⟩ (forall₂_congr fun k hk ↦ iff_congr Iff.rfl
      ⟨?_, ?_⟩)
  · obtain ⟨hk, hv⟩ := ZFSet.pair_mem_prod.mp (hτf.1 hkv)
    exact h k hk v hv hkv t ht
  · rintro ⟨v, -, hkv, h⟩
    exact (pair_mem_iff_apply hτf hk).mp hkv ▸ h
  · exact fun h ↦ ⟨_, apply_mem_codomain hτf hk, (pair_mem_iff_apply hτf hk).mpr rfl, h⟩

variable (hα : α ∈ aleph2In M.carrier) (hm : CofinalSeq M.carrier α m)

include hα hm

theorem CofinalSeq.apply_mem {ε : ZFSet.{u}} (hε : ε ∈ aleph1In M.carrier) :
    apply m ε ∈ aleph2In M.carrier :=
  isOrdinal_aleph2In.isTransitive _ hα (apply_mem_codomain hm.func hε)

/-- The families of the subsets of `D` in the stages of a sequence form a set in the later
extension. -/
private theorem exists_table (hD : D ∈ M.carrier) : ∃ R ∈ St hG (B.index_lt hα),
    ∀ ε ∈ aleph1In M.carrier, ∀ x,
      ZFSet.pair ε x ∈ R ↔ x ∈ stage hG (apply m ε) ∧ x ⊆ D := by
  have hN := ground_subset hG (B.index_lt hα)
  have hDN := hN hD
  have hp := powersetIn_mem hDN
  have h1 := hN (aleph1In_mem (M := M.carrier))
  have hαN := hN (trans aleph2In_mem hα)
  have hmN := hN hm.mem
  have hQ := stage_def hG (B.index_lt hα) hD
  have hRm : ZFSet.sep (fun z ↦ ∃ ε ∈ aleph1In M.carrier,
      ∃ x ∈ powersetIn (St hG (B.index_lt hα)) D, z = ZFSet.pair ε x ∧ ∃ ν ∈ α, ZFSet.pair ε ν ∈ m ∧
        (ν ∈ aleph2In M.carrier ∧ ν ⊆ α ∧ x ⊆ D) ∧ x ∈ stage hG ν)
      (ZFSet.prod (aleph1In M.carrier) (powersetIn (St hG (B.index_lt hα)) D)) ∈
        St hG (B.index_lt hα) := sep_mem_of_definable (by zfdef [hQ]) (prod_mem h1 hp)
  refine ⟨_, hRm, fun ε hε x ↦ ?_⟩
  have hν := hm.apply_mem hα hε
  have hνα := (isOrdinal_aleph2In.mem hα).isTransitive _ (apply_mem_codomain hm.func hε)
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, ε', hε', x', -, he, ν, -, h2, ⟨-, -, hx⟩, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := (pair_mem_iff_apply hm.func hε').mp h2
    exact ⟨h, hx⟩
  · rintro ⟨hxN, hx⟩
    have hxp := (mem_powersetIn hDN).mpr
      ⟨st_mono hG (B.index_lt hα) (B.index_lt hν) hνα (stage_eq hG hν ▸ hxN), hx⟩
    exact ⟨⟨hε, hxp⟩, ε, hε, x, hxp, rfl, _, apply_mem_codomain hm.func hε,
      (pair_mem_iff_apply hm.func hε).mpr rfl, ⟨hν, hνα, hx⟩, hxN⟩

omit hα hm in
/-- A bound for each member of a countable set gives a common bound in the sequence. -/
private theorem exists_common {C : ZFSet.{u}} (hC : C ∈ M.carrier)
    (hCc : IsCountableIn M.carrier C) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 M.carrier P) (hmono : ∀ x ∈ C, ∀ y ∈ aleph1In M.carrier, ∀ z ∈
      aleph1In M.carrier, y ∈ z → P x y → P x z)
    (h : ∀ x ∈ C, ∃ y ∈ aleph1In M.carrier, P x y) :
    ∃ y ∈ aleph1In M.carrier, ∀ x ∈ C, P x y := by
  obtain ⟨β, hβ, hb⟩ := regular_bound aleph1In_mem isRegularCardinalIn_aleph1In
    omega_mem_aleph1In hC hCc hP h
  exact ⟨β, hβ, fun x hx ↦ let ⟨y, hy, h⟩ := hb x hx
    hmono x hx y (isOrdinal_aleph1In.isTransitive _ hβ hy) β hβ hy h⟩

/-- Countably many conditions of the stage `α` belong to a stage of the sequence. -/
private theorem exists_support {v : ZFSet.{u}} (hv : v ∈ M.carrier)
    (hvc : IsCountableIn M.carrier v) (hvs : v ⊆ fsDomain M.carrier α) :
    ∃ y ∈ aleph1In M.carrier, ∀ t ∈ v, ∀ ν ∈ α, ZFSet.pair y ν ∈ m → dom t ⊆ ν := by
  have hαM := trans aleph2In_mem hα
  have hmM := hm.mem
  have hup {y z ν : ZFSet.{u}} (hy : y ∈ aleph1In M.carrier) (hz : z ∈ aleph1In M.carrier)
      (hyz : y ∈ z) (hν : ZFSet.pair z ν ∈ m) :
      ∃ ν' ∈ α, ZFSet.pair y ν' ∈ m ∧ ν' ⊆ ν := by
    obtain rfl := (pair_mem_iff_apply hm.func hz).mp hν
    exact ⟨_, apply_mem_codomain hm.func hy, (pair_mem_iff_apply hm.func hy).mpr rfl,
      hm.mono hα hy hz ((isOrdinal_aleph1In.mem hz).isTransitive _ hyz)⟩
  refine exists_common hv hvc (P := fun t y ↦ ∀ ν ∈ α, ZFSet.pair y ν ∈ m → dom t ⊆ ν)
    (by zfdef) (fun t _ y hy z hz hyz h ν _ hν ↦ ?_) fun t ht ↦ ?_
  · obtain ⟨ν', h1, h2, h3⟩ := hup hy hz hyz hν
    exact fun x hx ↦ h3 (h ν' h1 h2 hx)
  · obtain ⟨htM, htp, -, htd⟩ := (mem_fsDomain hαM).mp (hvs ht)
    have hts (x : ZFSet.{u}) (hx : x ∈ dom t) : x ∈ α :=
      let ⟨_, h⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (htp h)).1
    obtain ⟨y, hy, h⟩ := exists_common (dom_mem htM)
      (isCountableIn_of_isFiniteIn (dom_mem htM) htd)
      (P := fun x y ↦ ∀ ν ∈ α, ZFSet.pair y ν ∈ m → x ∈ ν) (by zfdef)
      (fun x _ y hy z hz hyz h ν _ hν ↦ by
        obtain ⟨ν', h1, h2, h3⟩ := hup hy hz hyz hν
        exact h3 (h ν' h1 h2)) fun x hx ↦ by
          obtain ⟨y, hy, h⟩ := hm.cofinal x (hts x hx)
          exact ⟨y, hy, fun ν _ hν ↦ (pair_mem_iff_apply hm.func hy).mp hν ▸ h⟩
    exact ⟨y, hy, fun ν hν h1 x hx ↦ h x hx ν hν h1⟩

/-- The parts of the subsets of `ω₁ × ω` belong to late stages of the sequence. -/
private theorem exists_capture (hS : S ∈ St hG (B.index_lt hα))
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) h ∧
      ∀ δ ∈ aleph1In M.carrier, ∀ ε ∈ aleph1In M.carrier, (∀ ξ ∈ δ, apply h ξ ∈ ε) →
        S ∩ ZFSet.prod δ ZFSet.omega ∈ stage hG (apply m ε) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hD := prod_mem h1 hω
  have hαM := trans aleph2In_mem hα
  have hmM := hm.mem
  have hKM := cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M.carrier)))
  obtain ⟨τ, hτ, hτα, hτv⟩ := (mem_st_iff hG (B.index_lt hα) hα (fun _ h ↦ h) hD hSs).mp hS
  obtain ⟨hτM, hτf⟩ := (mem_ocaNames hD).mp hτ
  have hd : Definable2 M.carrier (fun q y ↦ ∀ v ∈ cntSubsetsIn M.carrier
      (fsDomain M.carrier (aleph2In M.carrier)), ZFSet.pair q v ∈ τ → ∀ ν ∈ α,
        ZFSet.pair y ν ∈ m → ∀ t ∈ v, dom t ⊆ ν) := by zfdef
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable h1 h1
    (P := fun ξ y ↦ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ v ∈ cntSubsetsIn M.carrier
      (fsDomain M.carrier (aleph2In M.carrier)), ZFSet.pair (ZFSet.pair ξ n) v ∈ τ → ∀ ν ∈ α,
        ZFSet.pair y ν ∈ m → ∀ t ∈ v, dom t ⊆ ν) (by zfdef) fun ξ hξ ↦ by
    have hξM := trans h1 hξ
    refine exists_common hω isCountableIn_omega (by zfdef)
      (fun n _ y hy z hz hyz h v hv hnv ν _ hν t ht x hx ↦ ?_) fun n hn ↦ ?_
    · obtain rfl := (pair_mem_iff_apply hm.func hz).mp hν
      exact hm.mono hα hy hz ((isOrdinal_aleph1In.mem hz).isTransitive _ hyz)
        (h v hv hnv _ (apply_mem_codomain hm.func hy) ((pair_mem_iff_apply hm.func hy).mpr rfl)
          t ht hx)
    · have hk : ZFSet.pair ξ n ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega :=
        ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
      have hv := apply_mem_codomain hτf hk
      obtain ⟨hvM, -, hvc⟩ := (mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mp hv
      obtain ⟨y, hy, h⟩ := exists_support hα hm hvM hvc
        fun t ht ↦ hτα.mem_fsDomain hD hτ hα hk ht
      exact ⟨y, hy, fun v _ hkv ν hν h2 t ht ↦
        h t ((pair_mem_iff_apply hτf hk).mp hkv ▸ ht) ν hν h2⟩
  refine ⟨h, hh, hhf, fun δ hδ ε hε hle ↦ ?_⟩
  have hν := hm.apply_mem hα hε
  have hνα := (isOrdinal_aleph2In.mem hα).isTransitive _ (apply_mem_codomain hm.func hε)
  have hδs := isOrdinal_aleph1In.isTransitive _ hδ
  rw [stage_eq hG hν]
  have hN := ground_subset hG (B.index_lt hν)
  have hK := hN hKM
  have hτN := hN hτM
  have hs := gs_mem hG (B.index_lt hν)
  have hsep : ZFSet.sep (fun k ↦ ∃ v ∈ cntSubsetsIn M.carrier
      (fsDomain M.carrier (aleph2In M.carrier)), ZFSet.pair k v ∈ τ ∧ ∃ t ∈ v,
        t ∈ gs (G := G) (B.index_lt hν)) (ZFSet.prod δ ZFSet.omega) ∈ St hG (B.index_lt hν) :=
    sep_mem_of_definable (by zfdef) (hN (prod_mem (trans h1 hδ) hω))
  convert hsep using 1
  ext k
  rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
  refine and_congr_right fun hk ↦ ?_
  obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hk
  have hkD : ZFSet.pair ξ n ∈ ZFSet.prod (aleph1In M.carrier) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hδs hξ, hn⟩
  have hv := apply_mem_codomain hτf hkD
  have hkv := (pair_mem_iff_apply hτf hkD).mpr rfl
  have hy := apply_mem_codomain hhf (hδs hξ)
  have hgs {t : ZFSet.{u}} (ht : t ∈ apply τ (ZFSet.pair ξ n)) :
      t ∈ gs (G := G) (B.index_lt hα) ↔ t ∈ gs (G := G) (B.index_lt hν) := by
    have h2 := hτα.mem_fsDomain hD hτ hα hkD ht
    have h3 := hhs ξ (hδs hξ) n hn _ hv hkv _ (apply_mem_codomain hm.func hy)
      ((pair_mem_iff_apply hm.func hy).mpr rfl) t ht
    have h4 := hm.mono hα hy hε
      ((isOrdinal_aleph1In.mem hε).isTransitive _ (hle ξ hξ))
    have h5 : t ∈ fsDomain M.carrier (apply m ε) :=
      (mem_fsDomain_iff_dom_subset (trans aleph2In_mem hν) hαM hνα).mpr
        ⟨h2, fun x hx ↦ h4 (h3 hx)⟩
    rw [mem_gs hG, mem_gs hG, and_iff_left h2, and_iff_left h5]
  rw [hτv _ hkD]
  constructor
  · rintro ⟨t, ht, h2⟩
    exact ⟨_, hv, hkv, t, ht, (hgs ht).mp h2⟩
  · rintro ⟨v, -, h2, t, ht, h3⟩
    obtain rfl := (pair_mem_iff_apply hτf hkD).mp h2
    exact ⟨t, ht, (hgs ht).mpr h3⟩

/-- **The filtration of a stage.** Let `m` be an increasing cofinal sequence of length `ω₁` of
stages below `α`. If the stage `α` contains Cohen reals over all of them, then the stages of the
sequence filter the stage `α`. -/
theorem filtration_stage (hcoh : ∀ ε ∈ aleph1In M.carrier, ∃ x : Set ℕ,
      FilterMiller.Real (St hG (B.index_lt hα)) x ∧ CohenOver (stage hG (apply m ε)) x) :
    Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) := by
  have he := aleph1_st hG (B.index_lt hα)
  have hαo := isOrdinal_aleph2In.mem hα
  refine ⟨fun ε hε ↦ ?_, fun ε hε δ hδ ↦ ?_, fun ε hε δ hδ ↦ ?_, ?_, ?_, ?_, fun S hS hSs ↦ ?_⟩
  · rw [he] at hε
    rw [stage_eq hG (hm.apply_mem hα hε)]
    exact st_mono hG _ _ (hαo.isTransitive _ (apply_mem_codomain hm.func hε))
  · rw [he] at hε
    have hδ1 := isOrdinal_aleph1In.isTransitive _ hε hδ
    rw [stage_eq hG (hm.apply_mem hα hε), stage_eq hG (hm.apply_mem hα hδ1)]
    exact st_mono hG _ _ (hm.mono hα hδ1 hε ((isOrdinal_aleph1In.mem hε).isTransitive _ hδ))
  · rw [he] at hε hδ
    rw [stage_eq hG (hm.apply_mem hα hε)]
    exact (isCountableIn_of_mem_aleph1In hδ).in_larger_model (ground_subset hG _)
  · rw [he]
    exact exists_table hG hα hm omega_mem
  · rw [he]
    exact exists_table hG hα hm (prod_mem aleph1In_mem omega_mem)
  · rw [he]
    exact hcoh
  · rw [he] at hSs ⊢
    obtain ⟨h, hh, h1⟩ := exists_capture hG hα hm hS hSs
    exact ⟨h, ground_subset hG _ hh, h1⟩

end Stage

end TopologyByExample.TrivialAutomorphisms
