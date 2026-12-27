/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.QSetIteration.Preserve
public import TopologyByExample.Forcing.TightnessKept.Steps
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.TightnessKept.Continuum

/-!
# Inseparable steps in finite support iterations

Consider a finite support iteration of length `ω₂` over a model of the continuum hypothesis, where
each iterand is locally compatible, has countable traces or adds no sets of natural numbers. We show
that in the final model every increasing `ω₁`-tower has inseparable steps. The tower belongs to the
extension by a stage before `ω₂`. The continuum hypothesis holds there and gives inseparable
steps, and these stay inseparable at all later stages.

At a limit stage of countable cofinality, a set which almost contains unboundedly many
members of the sequence includes a set from an earlier stage with the same property. At other limit
stages there are no new sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sets of natural numbers which are almost disjoint only from boundedly many `Y α`. -/
private noncomputable def fat (O Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ β ∈ O, ∀ α ∈ O, AlmostOut Y α e → α ∈ β) (ZFSet.powerset ZFSet.omega)

/-- A sequence is inseparable if and only if the union of unboundedly many of its members in the
model is always almost disjoint only from boundedly many members. -/
private theorem inseparable_iff_catches {N : Set ZFSet.{u}} [TransitiveModel N] {Y : ZFSet.{u}}
    (hY : Y ∈ N) : Inseparable N (aleph1In N) Y ↔
      Catches (aleph1In N) Y (fat (aleph1In N) Y) N := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  constructor
  · intro h S hS hSO hu
    refine ⟨ZFSet.sep (fun n ↦ ∃ ξ ∈ S, ZFSet.pair ξ n ∈ Y) ZFSet.omega, ?_,
      fun n hn ↦ (ZFSet.mem_sep.mp hn).2⟩
    refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr ZFSet.sep_subset, ?_⟩
    refine (h _ (sep_mem_of_definable (by zfdef) hω)).resolve_left ?_
    rintro ⟨β, hβ, h⟩
    obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
    exact ZFSet.mem_asymm hβξ (h ξ (hSO hξ) ⟨∅, ZFSet.omega_zero, fun n hn _ hnY ↦
      ZFSet.mem_sep.mpr ⟨hn, ξ, hξ, hnY⟩⟩)
  · intro h C hC
    by_contra! hno
    obtain ⟨hin, hout⟩ := hno
    let S := ZFSet.sep (fun α ↦ ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
      ZFSet.pair α n ∈ Y → n ∈ C) (aleph1In N)
    have hS : S ∈ N := sep_mem_of_definable (by zfdef) hO
    have hlate {β α : ZFSet.{u}} (hβ : β ∈ aleph1In N) (hα : α ∈ aleph1In N)
        (h : α ∉ insert β β) : β ∈ α := by
      rcases (isOrdinal_aleph1In.mem hβ).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
        h' | rfl | h'
      exacts [h', (h (ZFSet.mem_insert _ _)).elim, (h (ZFSet.mem_insert_of_mem _ h')).elim]
    obtain ⟨k, hk, hSk⟩ := exists_unbounded_piece hω isCountableIn_omega hS
      (R := fun k α ↦ ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair α n ∈ Y → n ∈ C) (by zfdef)
      (fun β hβ ↦ by
        obtain ⟨α, hα, h, hn⟩ := hin _ (isLimitOrdinal_aleph1In.2.2 β hβ)
        exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, h⟩, hlate hβ hα hn⟩) ZFSet.sep_subset
      fun α hα ↦ (ZFSet.mem_sep.mp hα).2
    have hkN := trans hω hk
    obtain ⟨e, he, hcov⟩ := h (ZFSet.sep (fun α ↦ ∀ n ∈ ZFSet.omega, k ∈ n →
      ZFSet.pair α n ∈ Y → n ∈ C) (aleph1In N)) (sep_mem_of_definable (by zfdef) hO)
      ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨α, hα, h, hβα⟩ := hSk β hβ
        exact ⟨α, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hα).1, h⟩, hβα⟩
    obtain ⟨-, β, hβ, hb⟩ := ZFSet.mem_sep.mp he
    obtain ⟨α, hα, ⟨l, hl, hC⟩, hαβ⟩ := hout β hβ
    obtain ⟨m, hm, hm'⟩ := omega_max hk hl
    refine hαβ (hb α hα ⟨m, hm, fun n hn hmn hnY hne ↦ ?_⟩)
    obtain ⟨hkn, hln⟩ := hm' n hn hmn
    obtain ⟨ξ, hξ, hnξ⟩ := hcov n hne
    exact hC n hn hln hnY ((ZFSet.mem_sep.mp hξ).2 n hn hkn hnξ)

/-- Linked relations are locally compatible. -/
theorem Linked.exists_locallyCompatible {N : Set ZFSet.{u}} [TransitiveModel N]
    {d : EscapeData.{u}} {R c e : ZFSet.{u}} (h : Linked d R c e) (hd : d.In N) (hc : c ∈ N)
    (he : e ∈ N) (hF : IsCountableIn N d.F) : ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧
      LocallyCompatible d.W R J V := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hdW := hd.W
  have hdZ := hd.Z
  have hdF := hd.F
  have hJ := prod_mem hω hdF
  let V := ZFSet.pairSep (fun ξ j ↦ ∃ n ∈ ZFSet.omega, ∃ O ∈ d.F, j = ZFSet.pair n O ∧
    ZFSet.pair ξ n ∈ c ∧ ∃ z ∈ d.Z, ZFSet.pair ξ z ∈ e ∧ ∀ i ∈ O, i ∉ z) d.W
      (ZFSet.prod ZFSet.omega d.F)
  have hV {ξ n O : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n O) ∈ V ↔
      ξ ∈ d.W ∧ n ∈ ZFSet.omega ∧ O ∈ d.F ∧ ZFSet.pair ξ n ∈ c ∧
        ∃ z ∈ d.Z, ZFSet.pair ξ z ∈ e ∧ Avoids O z := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, j, -, hj, n', hn', O', hO', hj', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj'
      exact ⟨ha, hn', hO', h⟩
    · rintro ⟨hξ, hn, hO, h⟩
      exact ⟨ξ, hξ, _, ZFSet.pair_mem_prod.mpr ⟨hn, hO⟩, rfl, n, hn, O, hO, rfl, h⟩
  refine ⟨_, hJ, V, pairSep_mem (by zfdef) hdW hJ,
    isCountableIn_prod hω hdF isCountableIn_omega hF, fun ζ hζ η hη hζη ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := h.colour.2 η hη
  obtain ⟨z, hz, -⟩ := h.label.2 η hη
  have hn' := (ZFSet.pair_mem_prod.mp (h.colour.1 hn)).2
  have hz' := (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2
  obtain ⟨O, hO, hOz, hcomp⟩ := h.compat ζ hζ η hη hζη n hn' hn z hz' hz
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn', hO⟩, hV.mpr ⟨hη, hn', hO, hn, z, hz', hz, hOz⟩,
    fun ξ hξ hξV ↦ ?_⟩
  obtain ⟨-, -, -, hξn, z', hz', hξz, hOz'⟩ := hV.mp hξV
  exact hcomp ξ hξ hξn z' hz' hξz hOz'

/-- The natural numbers inject into the pairs of a pair of natural numbers and a member of a
nonempty set. -/
theorem omega_injects_labelled {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
    (hF : F ∈ N) (h0 : ∅ ∈ F) : HasInjectionIn N ZFSet.omega
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h0N := empty_mem N
  have hm {n j : ZFSet.{u}} : ZFSet.pair n j ∈
      ZFSet.pairSep (fun n j ↦ j = ZFSet.pair (ZFSet.pair n n) ∅) ZFSet.omega
        (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) ↔
          n ∈ ZFSet.omega ∧ j = ZFSet.pair (ZFSet.pair n n) ∅ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hn, rfl⟩
      exact ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hn⟩, h0⟩, rfl, rfl⟩
  refine ⟨_, pairSep_mem (by zfdef) hω (prod_mem (prod_mem hω hω) hF), ⟨fun z hz ↦ ?_,
    fun n hn ↦ ⟨_, hm.mpr ⟨hn, rfl⟩, fun j hj ↦ (hm.mp hj).2⟩⟩, fun n _ m _ j _ h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp ((hm.mp h).2.symm.trans (hm.mp h').2)).1).1

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The relation used at every stage is locally compatible, has countable traces, or settles
relations with values in `I`. -/
@[expose] def KeepsSteps (B : Book M) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ J ∈ (M.extend _ hK).carrier, ∃ V ∈ (M.extend _ hK).carrier,
        IsCountableIn (M.extend _ hK).carrier J ∧
          LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) J V) ∨
      CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If an extension has no new subsets of an infinite set `I`, then it has no new sets of natural
numbers. -/
private theorem no_new_omega {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hN : N ⊆ N') {I : ZFSet.{u}} (hI : I ∈ N) (hωI : HasInjectionIn N ZFSet.omega I)
    (h : ∀ C ∈ N', C ⊆ I → C ∈ N) : ∀ C ∈ N', C ⊆ ZFSet.omega → C ∈ N := by
  intro C hC hCω
  obtain ⟨f, hf, hff, hfi⟩ := hωI
  have hfN := hN hf
  have hD := h (ZFSet.sep (fun i ↦ ∃ n ∈ C, ZFSet.pair n i ∈ f) I)
    (sep_mem_of_definable (by zfdef) (hN hI)) ZFSet.sep_subset
  generalize hDe : ZFSet.sep (fun i ↦ ∃ n ∈ C, ZFSet.pair n i ∈ f) I = D at hD
  have he : C = ZFSet.sep (fun n ↦ ∃ i ∈ D, ZFSet.pair n i ∈ f) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      obtain ⟨i, hi, -⟩ := hff.2 n (hCω hn)
      exact ⟨hCω hn, i, hDe ▸ ZFSet.mem_sep.mpr
        ⟨(ZFSet.pair_mem_prod.mp (hff.1 hi)).2, n, hn, hi⟩, hi⟩
    · rintro ⟨hn, i, hi, hni⟩
      obtain ⟨hiI, m, hm, hmi⟩ := ZFSet.mem_sep.mp (hDe ▸ hi)
      exact hfi m (hCω hm) n hn i hiI hmi hni ▸ hm
  rw [he]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- A sequence which is inseparable in the extension by the stage `β₀` is inseparable in the
extensions by all later stages. -/
theorem inseparable_extend {I Y β₀ : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hωI : HasInjectionIn M.carrier ZFSet.omega I) (hB : B.KeepsSteps I) (hβ₀ : B.Index β₀)
    {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀) (hY : Y ∈ (M.extend _ hK₀).carrier)
    (h : Inseparable (M.extend _ hK₀).carrier (aleph1In M.carrier) Y) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Inseparable (M.extend _ hG).carrier (aleph1In M.carrier) Y := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hGK
  have hαo := B.index_ordinal hα
  have h0o := B.index_ordinal hβ₀
  by_cases he : β₀ = α
  · subst he
    obtain rfl : G = K₀ := (res_self hα hG).symm.trans hGK
    exact h
  have h0α : β₀ ∈ α := by
    rcases h0o.mem_trichotomous hαo with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  -- the induction hypothesis for the restriction of `G`
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Inseparable (M.extend _ hK).carrier (aleph1In M.carrier) Y ∧
        Y ∈ (M.extend _ hK).carrier := by
    have hβi := B.index_of_mem hα hβ
    have hrr : B.res (B.res G β) β₀ = K₀ := hGK ▸ Set.ext fun _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hβi hβ₀ h0 h.2⟩, h.2⟩⟩
    exact ⟨ih β hβ h0 hβi _ hK hrr, fsIter_extend_subset B.mem B.func hβi hβ₀ h0 hK₀ hK hrr hY⟩
  have h1 (β : ZFSet.{u}) (hβ : B.Index β) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hβ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β hβ) hK
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      fsIter_extend_subset B.mem B.func hα (B.index_lt hβ)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    obtain ⟨hin, hYK⟩ := ih' β (ZFSet.mem_insert β β) h0β hK
    by_cases hgood : B.Good β
    · rcases hB β hβ hgood _ hK with ⟨J, hJ, V, hV, hJc, hL⟩ | ht | hS
      · exact inseparable_succ_local hβ hgood hG hK hJ hJc hV hL hYK hin
      · exact inseparable_succ_traces hβ hgood hG hK ht hYK hin
      · exact hin.of_no_new (no_new_omega hKG (hMK hI)
          (let ⟨f, hf, h⟩ := hωI; ⟨f, hMK hf, h⟩) fun C hC hCI ↦
            no_new_settles hβ hgood hG hK hI hS hC hCI)
    · exact hin.of_no_new fun C hC hCω ↦ no_new_bad hβ hgood hG hK omega_mem hC hCω
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro C hC
      have hS : ZFSet.sep (· ∈ C) ZFSet.omega ∈ (M.extend _ hG).carrier :=
        sep_mem_of_definable (by zfdef) omega_mem
      obtain ⟨β, hβ, hK, hSK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG
        omega_mem isCountableIn_omega hS ZFSet.sep_subset
      obtain ⟨γ, hγ, hβγ, h0γ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ β₀ ⊆ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) h0o with h | rfl | h
        exacts [⟨β₀, h0α, h0o.isTransitive _ h, fun _ h ↦ h⟩,
          ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hαo.mem hβ).isTransitive _ h⟩]
      have hγi := B.index_of_mem hα hγ
      have hKγ := res_generic hα hγi (B.subset_of_mem hα hγ) hG
      have hSγ := fsIter_extend_subset B.mem B.func hγi (B.index_of_mem hα hβ) hβγ hK hKγ
        (Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦
          ⟨⟨h.1, domain_mono hγi (B.index_of_mem hα hβ) hβγ h.2⟩, h.2⟩⟩) hSK
      have hm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
          n ∈ ZFSet.sep (· ∈ C) ZFSet.omega ↔ n ∈ C := ZFSet.mem_sep.trans (and_iff_right hn)
      exact ((ih' γ hγ h0γ hKγ).1 _ hSγ).imp
        (fun ⟨b, hb, h⟩ ↦ ⟨b, hb, fun α hα ⟨k, hk, hin⟩ ↦
          h α hα ⟨k, hk, fun n hn hkn hY ↦ (hm hn).mpr (hin n hn hkn hY)⟩⟩)
        fun ⟨b, hb, h⟩ ↦ ⟨b, hb, fun α hα ⟨k, hk, hout⟩ ↦
          h α hα ⟨k, hk, fun n hn hkn hY hS ↦ hout n hn hkn hY ((hm hn).mp hS)⟩⟩
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      have hYG : Y ∈ (M.extend _ hG).carrier :=
        fsIter_extend_subset B.mem B.func hα hβ₀ hs hK₀ hG hGK hY
      have h := catches_limit (r := Y) (E := fat (aleph1In M.carrier) Y) hα h0 hlim h0α hK hKc hKα
        hcof hG fun β hβ h0 hK ↦ by
          obtain ⟨hin, hYK⟩ := ih' β hβ h0 hK
          have := h1 β (B.index_of_mem hα hβ) hK
          exact this ▸ (inseparable_iff_catches hYK).mp (this.symm ▸ hin)
      exact h1 α hα hG ▸ (inseparable_iff_catches hYG).mpr ((h1 α hα hG).symm ▸ h)

/-- **Inseparable steps in the final model.** -/
theorem KeepsSteps.inseparableStepsIn {I : ZFSet.{u}} (hB : B.KeepsSteps I) (hI : I ∈ M.carrier)
    (hωI : HasInjectionIn M.carrier ZFSet.omega I) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    InseparableStepsIn (M.extend _ hG).carrier := by
  intro A hA hT
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  rw [h1] at hT ⊢
  let A' := ZFSet.sep (· ∈ A) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hA' : A' ∈ (M.extend _ hG).carrier :=
    sep_mem_of_definable (by zfdef) (hMG (prod_mem hO hω))
  have hm {α n : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair α n ∈ A' ↔ ZFSet.pair α n ∈ A :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  -- the tower belongs to the extension by a stage before `ω₂`
  obtain ⟨γ, hγ, hAγ⟩ := exists_stage_forall hG [A'] fun X hX ↦ by
    obtain rfl := List.mem_singleton.mp hX
    exact ⟨hA', _, prod_mem hO hω, hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hO hω (hasInjectionIn_refl hO)
      (hasInjectionIn_of_subset hω omega_subset_aleph1In), ZFSet.sep_subset⟩
  have hs := isOrdinal_aleph2In.isTransitive _ hγ
  have hK := res_generic B.index_top (B.index_lt hγ) hs hG
  have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset B.mem B.func B.index_top (B.index_lt hγ) hs hK hG rfl
  have h1K : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) hK
  have hT' : IsIncreasingTowerOn (aleph1In M.carrier) A' := by
    refine ⟨fun α hα k hk ↦ ?_, fun β hβ α hαβ ↦ ?_⟩
    · obtain ⟨n, hn, hkn, h⟩ := hT.1 α hα k hk
      exact ⟨n, hn, hkn, (hm hα hn).mpr h⟩
    · have hα := isOrdinal_aleph1In.isTransitive _ hβ hαβ
      obtain ⟨⟨k, hk, h⟩, h'⟩ := hT.2 β hβ α hαβ
      refine ⟨⟨k, hk, fun n hn hkn hnA ↦ (hm hβ hn).mpr (h n hn hkn ((hm hα hn).mp hnA))⟩,
        fun k hk ↦ ?_⟩
      obtain ⟨n, hn, hkn, h1, h2⟩ := h' k hk
      exact ⟨n, hn, hkn, (hm hβ hn).mpr h1, fun h ↦ h2 ((hm hα hn).mp h)⟩
  have hsteps := inseparableStepsIn_of_chIn (B.chIn_stage hCH hγ hK) A'
    (hAγ hK A' (List.mem_singleton.mpr rfl))
  rw [h1K] at hsteps
  obtain ⟨g, hg, hgf, Y, hY, hYs, hin⟩ := hsteps hT'
  refine ⟨g, hKG hg, hgf, Y, hKG hY, fun α hα β hβ hαβ ↦ ?_,
    inseparable_extend hI hωI hB (B.index_lt hγ) hK hY hin _ hs B.index_top G hG rfl⟩
  exact ⟨(hYs α hα β hβ hαβ).1, fun n hn ↦ ((hYs α hα β hβ hαβ).2 n hn).trans
    (and_congr (hm hβ hn) (not_congr (hm hα hn)))⟩

end Book

end TopologyByExample.Forcing
