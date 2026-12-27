/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.ConvergenceModels.Closure
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflecting a filter and a dense family to a small Cohen extension

Let `V` be the extension of a model `M` of CH by `κ` Cohen reals, let `F` be a free filter and let
`K` be a dense family of infinite sets of naturals in `V`. There is a set `e` of at most `ℵ₁`
indices in `M` such that the extension `N` of `M` by the reals with index in `e` contains the traces
of `F` and `K`, and the trace of `K` is dense in `N`. Every set of naturals in `V` is read from the
generic filter by a countable set of pairs in `M`. The membership of the set read by such a code in
`F` or in `K` is decided by countably many conditions, and by the countable chain condition there
are countably many candidates for a member of `K` contained in it. The set `e` comes from a small
set of pairs closed under these operations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel CohenSymmetry SplittingCompacta

section Names

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}

/-- A subset of a set `D` of the ground model is given in a ccc extension by a function assigning a
countable set of conditions to each element of `D`. -/
theorem exists_deciding (hP : HasCCC M.carrier P) (hG : IsGeneric P G) {D Z : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hZ : Z ∈ (M.extend P hG).carrier) :
    ∃ Φ ∈ M.carrier, ZFSet.IsFunc D (cntSubsetsIn M.carrier P.P) Φ ∧
      ∀ d ∈ D, (d ∈ Z ↔ ∃ p ∈ apply Φ d, p ∈ G) := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hZ
  obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hD hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hD (antichainsIn_mem P)).mp hF
  refine ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩, fun d hd ↦ h d hd G hG⟩
  obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
  obtain ⟨hA, hA'⟩ := (mem_antichainsIn P).mp hA
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn P.P_mem).mpr ⟨hA, hA'.1, hP A hA hA'⟩⟩

/-- The set of naturals read by a code `s` from the filter `G`. -/
@[expose] def Reads (G : Set ZFSet.{u}) (s x : ZFSet.{u}) : Prop :=
  x ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega, (n ∈ x ↔ ∃ p ∈ G, ZFSet.pair n p ∈ s)

theorem Reads.unique {s x y : ZFSet.{u}} (hx : Reads G s x) (hy : Reads G s y) : x = y := by
  ext n
  exact ⟨fun h ↦ (hy.2 n (hx.1 h)).mpr ((hx.2 n (hx.1 h)).mp h),
    fun h ↦ (hx.2 n (hy.1 h)).mpr ((hy.2 n (hy.1 h)).mp h)⟩

/-- Every set of naturals of a ccc extension is read by a countable code. -/
theorem exists_reads (hP : HasCCC M.carrier P) (hG : IsGeneric P G) {x : ZFSet.{u}}
    (hx : x ∈ (M.extend P hG).carrier) (hxω : x ⊆ ZFSet.omega) :
    ∃ s ∈ cntSubsetsIn M.carrier (ZFSet.prod ZFSet.omega P.P), Reads G s x := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := P.P_mem
  have hc := cntSubsetsIn_mem hPM
  obtain ⟨Φ, hΦ, hΦf, h⟩ := exists_deciding M P hP hG hω hx
  let s := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ A ∈ cntSubsetsIn M.carrier P.P,
    ZFSet.pair n A ∈ Φ ∧ ∃ p ∈ A, z = ZFSet.pair n p) (ZFSet.prod ZFSet.omega P.P)
  have hs : s ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hω hPM)
  have hms {n p : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n p ∈ s ↔ p ∈ apply Φ n := by
    constructor
    · intro h
      obtain ⟨-, n', -, A, -, hA, p', hp, he⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem (isFunction_of_isFunc hΦf) hA]
    · intro hp
      have hA := apply_mem_codomain hΦf hn
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hn, ((mem_cntSubsetsIn hPM).mp hA).2.1 hp⟩, n, hn, _, hA, pair_apply_mem_of_isFunc hΦf hn,
        p, hp, rfl⟩
  have hU : ZFSet.sUnion (ran Φ) ∈ M.carrier := sUnion_mem (ran_mem hΦ)
  have hUc : IsCountableIn M.carrier (ZFSet.sUnion (ran Φ)) :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hΦ) (isCountableIn_of_hasInjectionIn
      (ran_mem hΦ) hω (hasInjectionIn_ran_of_func hω hΦ hΦf) isCountableIn_omega) fun A hA ↦ by
        obtain ⟨n, hn, rfl⟩ := (range_iff hΦf).mp hA
        exact ((mem_cntSubsetsIn hPM).mp (apply_mem_codomain hΦf hn)).2.2
  have hsc : IsCountableIn M.carrier s := by
    refine isCountableIn_of_subset hs (prod_mem hω hU) (fun z hz ↦ ?_)
      (hasInjectionIn_trans (prod_mem hω hU) (prod_mem hω hω) hω
        (hasInjectionIn_prod_map hω hU hω hω isCountableIn_omega hUc)
        hasInjectionIn_omega_prod_omega)
    obtain ⟨n, hn, p, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_sUnion.mpr
      ⟨_, (range_iff hΦf).mpr ⟨n, hn, rfl⟩, (hms hn).mp hz⟩⟩
  refine ⟨s, (mem_cntSubsetsIn (prod_mem hω hPM)).mpr ⟨hs, ZFSet.sep_subset, hsc⟩, hxω,
    fun n hn ↦ (h n hn).trans (exists_congr fun p ↦ ?_)⟩
  rw [hms hn, and_comm]

theorem reads_def (hG : IsGeneric P G) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : genericSet P G ∈ N) : Definable2 N (Reads G) := by
  have : Definable2 N (fun s x ↦ x ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
      (n ∈ x ↔ ∃ p ∈ genericSet P G, ZFSet.pair n p ∈ s)) := by zfdef
  refine this.of_iff fun ρ _ ↦ ?_
  simp only [mem_genericSet hG.subset, Reads]

/-- Each code reads a set in every model containing the code and the generic filter. -/
theorem exists_read (hG : IsGeneric P G) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : genericSet P G ∈ N) {s : ZFSet.{u}} (hs : s ∈ N) : ∃ x ∈ N, Reads G s x := by
  refine ⟨ZFSet.sep (fun n ↦ ∃ p ∈ genericSet P G, ZFSet.pair n p ∈ s) ZFSet.omega,
    sep_mem_of_definable (by zfdef) omega_mem, ZFSet.sep_subset, fun n hn ↦ ?_⟩
  rw [ZFSet.mem_sep]
  simp only [mem_genericSet hG.subset, hn, true_and]

end Names

section Cohen

variable {M : CTM.{u}} {κ e p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The part of a generic filter given by a set of indices. -/
@[expose] def part (e : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ G ∧ dom (dom p) ⊆ e}

private theorem part_eq (hκ : κ ∈ M.carrier) (he : e ∈ M.carrier) (heκ : e ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    part e G = (inclusion hκ he heκ).preimage G := by
  ext p
  constructor
  · rintro ⟨h, hp⟩
    have hp := (sub_poset hκ he heκ).mpr ⟨hG.subset h, hp⟩
    exact ⟨hp, by rwa [show apply (inclusion hκ he heκ).fn p = p from apply_idFunc hp]⟩
  · rintro ⟨hp, h⟩
    rw [show apply (inclusion hκ he heκ).fn p = p from apply_idFunc hp] at h
    exact ⟨h, ((sub_poset hκ he heκ).mp hp).2⟩

/-- The part given by a set of indices in the ground model is generic. -/
theorem part_isGeneric (hκ : κ ∈ M.carrier) (he : e ∈ M.carrier) (heκ : e ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    IsGeneric (cohenPoset M.carrier e he) (part e G) :=
  part_eq hκ he heκ hG ▸ (inclusion hκ he heκ).preimage_isGeneric hG

/-- The model given by a set of indices is contained in the whole extension. -/
theorem part_subset (hκ : κ ∈ M.carrier) (he : e ∈ M.carrier) (heκ : e ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    (M.extend _ (part_isGeneric hκ he heκ hG)).carrier ⊆ (M.extend _ hG).carrier := by
  change genericExtension M.carrier _ (part e G) ⊆ _
  rw [part_eq hκ he heκ hG]
  exact (inclusion hκ he heκ).genericExtension_subset G

/-- The members of a model which belong to a set of reals decided by countable sets of conditions
form a set of the model. -/
private theorem exists_trace {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset M.carrier}
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) (hHN : genericSet Q H ∈ N) (hMN : M.carrier ⊆ N)
    {S C Φ Z : ZFSet.{u}} (hS : S ∈ M.carrier) (hC : C ∈ M.carrier) (hΦ : Φ ∈ M.carrier)
    (hΦf : ZFSet.IsFunc C S Φ) {E : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hread : ∀ x ∈ N, x ⊆ ZFSet.omega → ∃ s ∈ C, s ⊆ E ∧ Reads H s x)
    (hZ : ∀ s ∈ C, s ⊆ E → ∀ x, Reads H s x → (x ∈ Z ↔ ∃ p ∈ apply Φ s, p ∈ H)) :
    ∃ Z' ∈ N, ∀ x, x ∈ Z' ↔ (x ∈ Z ∧ x ⊆ ZFSet.omega) ∧ x ∈ N := by
  have hS := hMN hS
  have hC := hMN hC
  have hΦ := hMN hΦ
  have hE := hMN hE
  have hr := reads_def M Q hH hHN
  refine ⟨ZFSet.sep (fun x ↦ ∃ s ∈ C, s ⊆ E ∧ Reads H s x ∧ ∃ A ∈ S, ZFSet.pair s A ∈ Φ ∧
    ∃ p ∈ A, p ∈ genericSet Q H) (powersetIn N ZFSet.omega),
    sep_mem_of_definable (by zfdef [hr]) (powersetIn_mem omega_mem), fun x ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn omega_mem]
  constructor
  · rintro ⟨⟨hx, hxω⟩, s, hs, hsE, hsx, A, -, hA, p, hp, hpH⟩
    refine ⟨⟨(hZ s hs hsE x hsx).mpr ⟨p, ?_, (mem_genericSet hH.subset).mp hpH⟩, hxω⟩, hx⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hΦf) hA]
  · rintro ⟨⟨hxZ, hxω⟩, hx⟩
    obtain ⟨s, hs, hsE, hsx⟩ := hread x hx hxω
    obtain ⟨p, hp, hpH⟩ := (hZ s hs hsE x hsx).mp hxZ
    exact ⟨⟨hx, hxω⟩, s, hs, hsE, hsx, _, apply_mem_codomain hΦf hs,
      pair_apply_mem_of_isFunc hΦf hs, p, hp,
      (mem_genericSet hH.subset).mpr hpH⟩

/-- The conditions occurring in a countable code form a countable set. -/
theorem ran_code_mem {Y s : ZFSet.{u}} (hY : Y ∈ M.carrier)
    (hs : s ∈ cntSubsetsIn M.carrier (ZFSet.prod ZFSet.omega Y)) :
    ran s ∈ cntSubsetsIn M.carrier Y := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨hsM, hsX, hsc⟩ := (mem_cntSubsetsIn (prod_mem hω hY)).mp hs
  have hrM : ran s ∈ M.carrier := ran_mem hsM
  refine (mem_cntSubsetsIn hY).mpr ⟨hrM, fun p hp ↦ ?_,
    isCountableIn_of_hasSurjectionIn hrM hsM ?_ hsc⟩
  · obtain ⟨n, hn⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hsX hn)).2
  · obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable (M := M.carrier)
      (P := fun z p ↦ ∃ n ∈ ZFSet.omega, z = ZFSet.pair n p) hsM hrM (by zfdef) (by
        intro z hz
        obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hsX hz)
        exact ⟨p, mem_ran.mpr ⟨n, hz⟩, n, hn, rfl⟩)
    refine ⟨f, hf, hff, fun p hp ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_ran.mp hp
    obtain ⟨m, -, he⟩ := hfR _ hn
    have hg := pair_apply_mem_of_isFunc hff hn
    rw [← (ZFSet.pair_inj.mp he).2] at hg
    exact ⟨_, hn, hg⟩

/-- The set of pairs `w` contains all pairs whose condition only uses indices occurring in `s`, all
pairs formed with the conditions deciding the code `s`, and all candidates for the code `s`. -/
private def Next (M : CTM.{u}) (P : ForcingPoset M.carrier) (Φ Ψ T s w : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega,
    (∀ q ∈ P.P, (∀ i ∈ dom (dom q), ∃ z ∈ s, ∃ m ∈ ZFSet.omega, ∃ p ∈ P.P,
      z = ZFSet.pair m p ∧ i ∈ dom (dom p)) → ZFSet.pair n q ∈ w) ∧
    (∀ A ∈ cntSubsetsIn M.carrier P.P, ZFSet.pair s A ∈ Φ ∨ ZFSet.pair s A ∈ Ψ →
      ∀ q ∈ A, ZFSet.pair n q ∈ w) ∧
    ∀ D ∈ M.carrier, ZFSet.pair s D ∈ T → ∀ r ∈ D, r ⊆ w

/-- Every code has a countable next set. -/
private theorem exists_next (hκ : κ ∈ M.carrier) {C X Φ Ψ T s : ZFSet.{u}}
    (hXe : X = ZFSet.prod ZFSet.omega (cohenPoset M.carrier κ hκ).P)
    (hCe : C = cntSubsetsIn M.carrier X)
    (hΦf : ZFSet.IsFunc C (cntSubsetsIn M.carrier (cohenPoset M.carrier κ hκ).P) Φ)
    (hΨf : ZFSet.IsFunc C (cntSubsetsIn M.carrier (cohenPoset M.carrier κ hκ).P) Ψ)
    (hT : T ∈ M.carrier) (hTf : IsFunction T) (hTd : dom T = C)
    (hTc : ∀ s ∈ C, apply T s ⊆ C ∧ IsCountableIn M.carrier (apply T s)) (hs : s ∈ C) :
    ∃ w ∈ C, Next M (cohenPoset M.carrier κ hκ) Φ Ψ T s w := by
  let P := cohenPoset M.carrier κ hκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  have hX : X ∈ M.carrier := hXe ▸ prod_mem hω hP
  have mC {s : ZFSet.{u}} : s ∈ C ↔ s ∈ M.carrier ∧ s ⊆ X ∧ IsCountableIn M.carrier s :=
    hCe ▸ mem_cntSubsetsIn hX
  obtain ⟨hsM, hsX, hsc⟩ := mC.mp hs
  obtain ⟨hrM, hrP, hrc⟩ := (mem_cntSubsetsIn hP).mp
    (ran_code_mem hP ((mem_cntSubsetsIn (prod_mem hω hP)).mpr ⟨hsM, hXe ▸ hsX, hsc⟩))
  let d := coordinates (ran s)
  have hd := (mem_cntSubsetsIn hκ).mp (coordinates_countable hκ hrM hrc hrP)
  have hΦs := (mem_cntSubsetsIn hP).mp (apply_mem_codomain hΦf hs)
  have hΨs := (mem_cntSubsetsIn hP).mp (apply_mem_codomain hΨf hs)
  have hQ := (cohenPoset M.carrier d hd.1).P_mem
  have hQc := isCountableIn_cohenPoset_of_isCountableIn hd.1 hd.2.2
  let B := (cohenPoset M.carrier d hd.1).P ∪ (apply Φ s ∪ apply Ψ s)
  have hB : B ∈ M.carrier := union_mem hQ (union_mem hΦs.1 hΨs.1)
  have hBP : B ⊆ P.P := fun p hp ↦ by
    rcases ZFSet.mem_union.mp hp with hp | hp
    · exact ((sub_poset hκ hd.1 hd.2.1).mp hp).1
    · exact (ZFSet.mem_union.mp hp).elim (hΦs.2.1 ·) (hΨs.2.1 ·)
  have hBc : IsCountableIn M.carrier B :=
    isCountableIn_union hQ (union_mem hΦs.1 hΨs.1) hQc
      (isCountableIn_union hΦs.1 hΨs.1 hΦs.2.2 hΨs.2.2)
  obtain ⟨hTs, hTsc⟩ := hTc s hs
  have hTsM : apply T s ∈ M.carrier :=
    trans (ran_mem hT) (mem_ran.mpr ⟨s, pair_apply_mem hTf (hTd.symm ▸ hs)⟩)
  have hU : ZFSet.sUnion (apply T s) ∈ M.carrier := sUnion_mem hTsM
  have hUc := isCountableIn_sUnion_of_isCountableIn hTsM hTsc fun r hr ↦ (mC.mp (hTs hr)).2.2
  have hBω := prod_mem hω hB
  refine ⟨ZFSet.prod ZFSet.omega B ∪ ZFSet.sUnion (apply T s), mC.mpr ⟨union_mem hBω hU,
    fun z hz ↦ ?_, isCountableIn_union hBω hU (hasInjectionIn_trans hBω (prod_mem hω hω) hω
      (hasInjectionIn_prod_map hω hB hω hω isCountableIn_omega hBc)
        hasInjectionIn_omega_prod_omega) hUc⟩, fun n hn ↦ ⟨fun q hq h ↦ ?_,
        fun A _ hA q hq ↦ ?_, fun D _ hD r hr ↦ ?_⟩⟩
  · rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
      exact hXe ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hBP hp⟩
    · obtain ⟨r, hr, hz⟩ := ZFSet.mem_sUnion.mp hz
      exact (mC.mp (hTs hr)).2.1 hz
  · refine ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_union.mpr (.inl
      ((sub_poset hκ hd.1 hd.2.1).mpr ⟨hq, fun i hi ↦ ?_⟩))⟩))
    obtain ⟨z, hz, m, -, p, -, rfl, hi⟩ := h i hi
    obtain ⟨m', hm'⟩ := mem_dom.mp hi
    obtain ⟨b, hb⟩ := mem_dom.mp hm'
    exact mem_coordinates.mpr ⟨p, mem_ran.mpr ⟨m, hz⟩, m', b, hb⟩
  · refine ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_union.mpr (hA.imp (fun h ↦ ?_) fun h ↦ ?_)))⟩))
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hΦf) h]
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hΨf) h]
  · rw [← apply_eq_of_mem hTf hD] at hr
    exact fun z hz ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨r, hr, hz⟩))

/-- **Reflection.** For a free filter `F` and a dense family `K` in the extension of a model of CH
by `κ` Cohen reals, there is a set `e` of indices such that the submodel given by `e` contains the
traces of `F` and `K`, the trace of `K` is dense there, and the submodel has at most `ℵ₁` sets
of naturals. -/
theorem exists_reflection (hCH : CHIn M.carrier) (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {F K : ZFSet.{u}}
    (hF : F ∈ (M.extend _ hG).carrier) (hK : K ∈ (M.extend _ hG).carrier)
    (hKd : DenseFamilyIn (M.extend _ hG).carrier K) :
    ∃ (e : ZFSet.{u}) (he : e ∈ M.carrier) (heκ : e ⊆ κ),
      HasInjectionIn (M.extend _ hG).carrier
        (powersetIn (M.extend _ (part_isGeneric hκ he heκ hG)).carrier ZFSet.omega)
        (aleph1In M.carrier) ∧
      (∃ F' ∈ (M.extend _ (part_isGeneric hκ he heκ hG)).carrier, ∀ x, x ∈ F' ↔
        (x ∈ F ∧ x ⊆ ZFSet.omega) ∧ x ∈ (M.extend _ (part_isGeneric hκ he heκ hG)).carrier) ∧
      ∃ K' ∈ (M.extend _ (part_isGeneric hκ he heκ hG)).carrier, (∀ x ∈ K', x ∈ K) ∧
        DenseFamilyIn (M.extend _ (part_isGeneric hκ he heκ hG)).carrier K' := by
  let P := cohenPoset M.carrier κ hκ
  let V := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  have hMV : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hgV : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  let X := ZFSet.prod ZFSet.omega P.P
  have hX : X ∈ M.carrier := prod_mem hω hP
  let C := cntSubsetsIn M.carrier X
  have hC : C ∈ M.carrier := cntSubsetsIn_mem hX
  have hcP : cntSubsetsIn M.carrier P.P ∈ M.carrier := cntSubsetsIn_mem hP
  have hread := reads_def M P hG hgV
  have mC {s : ZFSet.{u}} : s ∈ C ↔ s ∈ M.carrier ∧ s ⊆ X ∧ IsCountableIn M.carrier s :=
    mem_cntSubsetsIn hX
  -- The codes of members of `F` and of `K`.
  have hcodes {Z : ZFSet.{u}} (hZ : Z ∈ V) : ∃ Φ ∈ M.carrier,
      ZFSet.IsFunc C (cntSubsetsIn M.carrier P.P) Φ ∧
        ∀ s ∈ C, ∀ x, Reads G s x → (x ∈ Z ↔ ∃ p ∈ apply Φ s, p ∈ G) := by
    have hCV := hMV hC
    obtain ⟨Φ, hΦ, hΦf, h⟩ := exists_deciding M P hccc hG hC (Z := ZFSet.sep
      (fun s ↦ ∃ x ∈ Z, Reads G s x) C) (sep_mem_of_definable (by zfdef [hread]) hCV)
    refine ⟨Φ, hΦ, hΦf, fun s hs x hsx ↦ Iff.trans ?_ (h s hs)⟩
    rw [ZFSet.mem_sep, and_iff_right hs]
    exact ⟨fun hx ↦ ⟨x, hx, hsx⟩, fun ⟨y, hy, hsy⟩ ↦ hsx.unique hsy ▸ hy⟩
  obtain ⟨Φ, hΦ, hΦf, hΦF⟩ := hcodes hF
  obtain ⟨Ψ, hΨ, hΨf, hΨK⟩ := hcodes hK
  -- Countably many candidates for a member of `K`.
  obtain ⟨t, ht, htf, htK⟩ := exists_selector_of_definable
    (P := fun s r ↦ ∀ x ∈ V, Reads G s x → IsInfiniteSubOmega x →
      ∃ y ∈ K, y ⊆ x ∧ IsInfiniteSubOmega y ∧ Reads G r y) (hMV hC) (hMV hC)
    (by unfold IsInfiniteSubOmega; zfdef [hread]) (by
      intro s hs
      obtain ⟨x, hx, hsx⟩ := exists_read M P hG hgV (hMV (mC.mp hs).1)
      by_cases hi : IsInfiniteSubOmega x
      · obtain ⟨y, hy, hyx, hyi⟩ := hKd x hx hi
        obtain ⟨r, hr, hry⟩ := exists_reads M P hccc hG (trans hK hy) hyi.1
        exact ⟨r, hr, fun x' _ hsx' _ ↦ ⟨y, hy, hsx.unique hsx' ▸ hyx, hyi, hry⟩⟩
      · exact ⟨s, hs, fun x' _ hsx' hi' ↦ (hi (hsx.unique hsx' ▸ hi')).elim⟩)
  obtain ⟨T, hT, hTf, hTd, hTc, htT⟩ := ccc_countable_approx M P hccc hG hC hC ht htf
  -- A small set of pairs closed under the operations.
  have hR : Definable2 M.carrier (Next M P Φ Ψ T) := by
    unfold Next
    zfdef
  obtain ⟨E, hE, hEX, hEs, hEc⟩ := exists_closed_subset hCH hX hR
    fun s hs ↦ exists_next hκ rfl rfl hΦf hΨf hT hTf hTd hTc hs
  -- The indices occurring in the set of pairs.
  let e := coordinates (ran E)
  have heM : e ∈ M.carrier := coordinates_mem (ran_mem hE)
  have he_iff {i : ZFSet.{u}} : i ∈ e ↔ ∃ n p, ZFSet.pair n p ∈ E ∧ i ∈ dom (dom p) := by
    rw [mem_coordinates]
    constructor
    · rintro ⟨p, hp, m, b, h⟩
      obtain ⟨n, hn⟩ := mem_ran.mp hp
      exact ⟨n, p, hn, mem_dom.mpr ⟨m, mem_dom.mpr ⟨b, h⟩⟩⟩
    · rintro ⟨n, p, hp, hi⟩
      obtain ⟨m, hm⟩ := mem_dom.mp hi
      obtain ⟨b, hb⟩ := mem_dom.mp hm
      exact ⟨p, mem_ran.mpr ⟨n, hp⟩, m, b, hb⟩
  have heκ : e ⊆ κ := fun i hi ↦ by
    obtain ⟨p, hp, m, b, h⟩ := mem_coordinates.mp hi
    obtain ⟨n, hn⟩ := mem_ran.mp hp
    exact (bit_bounds hκ (ZFSet.pair_mem_prod.mp (hEX hn)).2 h).1.1
  have hfull {n q : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hq : q ∈ P.P) (hqe : dom (dom q) ⊆ e) :
      ZFSet.pair n q ∈ E := by
    have hqM := trans hP hq
    have hdM : dom (dom q) ∈ M.carrier := dom_mem (dom_mem hqM)
    obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable (M := M.carrier)
      (P := fun i z ↦ ∃ m ∈ ZFSet.omega, ∃ p ∈ P.P, z = ZFSet.pair m p ∧ i ∈ dom (dom p))
      hdM hE (by zfdef) (by
        intro i hi
        obtain ⟨m, p, hp, hi⟩ := he_iff.mp (hqe hi)
        obtain ⟨hm, hpP⟩ := ZFSet.pair_mem_prod.mp (hEX hp)
        exact ⟨_, hp, m, hm, p, hpP, rfl, hi⟩)
    have hrE : ran f ⊆ E := fun z hz ↦ by
      obtain ⟨i, hi, rfl⟩ := (range_iff hff).mp hz
      exact apply_mem_codomain hff hi
    have hdc : IsCountableIn M.carrier (dom (dom q)) := by
      have := coordinates_countable hκ (singleton_mem hqM) (isCountableIn_singleton hqM)
        fun q' hq' ↦ ZFSet.mem_singleton.mp hq' ▸ hq
      rw [coordinates, ZFSet.sUnion_singleton] at this
      exact ((mem_cntSubsetsIn hκ).mp this).2.2
    obtain ⟨w, -, hwE, hw⟩ := hEc (ran f) (mC.mpr ⟨ran_mem hf, hrE.trans hEX,
      isCountableIn_of_hasInjectionIn (ran_mem hf) hdM (hasInjectionIn_ran_of_func hdM hf hff)
        hdc⟩) hrE
    exact hwE ((hw n hn).1 q hq fun i hi ↦ ⟨_, (range_iff hff).mpr ⟨i, hi, rfl⟩, hfR i hi⟩)
  have hEe {n q : ZFSet.{u}} (h : ZFSet.pair n q ∈ E) : dom (dom q) ⊆ e := fun i hi ↦
    he_iff.mpr ⟨n, q, h, hi⟩
  let Q := cohenPoset M.carrier e heM
  have hH := part_isGeneric hκ heM heκ hG
  let N := (M.extend Q hH).carrier
  have hNV : N ⊆ V := part_subset hκ heM heκ hG
  have hMN : M.carrier ⊆ N := subset_genericExtension Q hH.one_mem
  have hgN : genericSet Q (part e G) ∈ N := genericSet_mem_genericExtension Q hH.toIsFilter
  have hpart {s x : ZFSet.{u}} (hs : s ⊆ E) : Reads (part e G) s x ↔ Reads G s x := by
    refine and_congr_right fun _ ↦ forall₂_congr fun n _ ↦ iff_congr Iff.rfl (exists_congr
      fun p ↦ ?_)
    exact ⟨fun ⟨hp, h⟩ ↦ ⟨hp.1, h⟩, fun ⟨hp, h⟩ ↦ ⟨⟨hp, hEe (hs h)⟩, h⟩⟩
  have hNread (x : ZFSet.{u}) (hx : x ∈ N) (hxω : x ⊆ ZFSet.omega) :
      ∃ s ∈ C, s ⊆ E ∧ Reads (part e G) s x := by
    obtain ⟨s, hs, hsx⟩ := exists_reads M Q (cohenPoset_hasCCC heM) hH hx hxω
    obtain ⟨hsM, hsQ, hsc⟩ := (mem_cntSubsetsIn (prod_mem hω Q.P_mem)).mp hs
    have hsE : s ⊆ E := fun z hz ↦ by
      obtain ⟨n, hn, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hsQ hz)
      obtain ⟨hq, hqe⟩ := (sub_poset hκ heM heκ).mp hq
      exact hfull hn hq hqe
    exact ⟨s, mC.mpr ⟨hsM, hsE.trans hEX, hsc⟩, hsE, hsx⟩
  have hdec {Φ' : ZFSet.{u}} (hΦ' : ZFSet.IsFunc C (cntSubsetsIn M.carrier P.P) Φ')
      (hor : ∀ z ∈ Φ', z ∈ Φ ∨ z ∈ Ψ) {Z : ZFSet.{u}}
      (h : ∀ s ∈ C, ∀ x, Reads G s x → (x ∈ Z ↔ ∃ p ∈ apply Φ' s, p ∈ G)) (s : ZFSet.{u})
      (hs : s ∈ C) (hsE : s ⊆ E) (x : ZFSet.{u}) (hsx : Reads (part e G) s x) :
      x ∈ Z ↔ ∃ p ∈ apply Φ' s, p ∈ part e G := by
    refine (h s hs x ((hpart hsE).mp hsx)).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
      (and_iff_left ?_).symm)
    obtain ⟨w, -, hwE, hw⟩ := hEc s hs hsE
    exact hEe (hwE ((hw _ (zfNat_mem_omega 0)).2.1 _ (apply_mem_codomain hΦ' hs)
      (hor _ (pair_apply_mem_of_isFunc hΦ' hs)) p hp))
  obtain ⟨F', hF', hF'm⟩ := exists_trace hH hgN hMN hcP hC hΦ hΦf hE hNread
    (hdec hΦf (fun _ ↦ .inl) hΦF)
  obtain ⟨K', hK', hK'm⟩ := exists_trace hH hgN hMN hcP hC hΨ hΨf hE hNread
    (hdec hΨf (fun _ ↦ .inr) hΨK)
  refine ⟨e, heM, heκ, ?_, ⟨F', hF', hF'm⟩, K', hK', fun x hx ↦ ((hK'm x).mp hx).1.1,
    fun x hx hxi ↦ ?_⟩
  · -- The sets of naturals of the submodel are read by the countable subsets of `E`.
    have hcE : cntSubsetsIn M.carrier E ∈ M.carrier := cntSubsetsIn_mem hE
    have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hpN : powersetIn N ZFSet.omega ∈ V := hNV (powersetIn_mem omega_mem)
    obtain ⟨i, hi, hii⟩ := smallIn_countable_subsets (A := E) hEs hE hCH
    obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable (M := V)
      (P := fun x s ↦ Reads G s x) hpN (hMV hcE) (by zfdef [hread]) (by
        intro x hx
        obtain ⟨hx, hxω⟩ := (mem_powersetIn omega_mem).mp hx
        obtain ⟨s, hs, hsE, hsx⟩ := hNread x hx hxω
        obtain ⟨hsM, -, hsc⟩ := mC.mp hs
        exact ⟨s, (mem_cntSubsetsIn hE).mpr ⟨hsM, hsE, hsc⟩, (hpart hsE).mp hsx⟩)
    refine hasInjectionIn_trans hpN (hMV hcE) (hMV h1) ⟨f, hf, hff, fun x hx y hy s _ h h' ↦ ?_⟩
      ⟨i, hMV hi, hii⟩
    have h := apply_eq_of_mem (isFunction_of_isFunc hff) h ▸ hfR x hx
    have h' := apply_eq_of_mem (isFunction_of_isFunc hff) h' ▸ hfR y hy
    exact h.unique h'
  · obtain ⟨s, hs, hsE, hsx⟩ := hNread x hx hxi.1
    obtain ⟨y, hy, hyx, hyi, hr⟩ := htK s hs x (hNV hx) ((hpart hsE).mp hsx) hxi
    obtain ⟨w, -, hwE, hw⟩ := hEc s hs hsE
    have hTs := pair_apply_mem hTf (hTd.symm ▸ hs)
    have hrE : apply t s ⊆ E := ((hw _ (zfNat_mem_omega 0)).2.2 _
      (trans (ran_mem hT) (mem_ran.mpr ⟨s, hTs⟩)) hTs _ (htT s hs)).trans hwE
    obtain ⟨y', hy', hry'⟩ := exists_read M Q hH hgN 
      (hMN (mC.mp (apply_mem_codomain htf hs)).1)
    obtain rfl := ((hpart hrE).mp hry').unique hr
    exact ⟨y', (hK'm y').mpr ⟨⟨hy, hyi.1⟩, hy'⟩, hyx, hyi⟩

end Cohen

end TopologyByExample.Forcing.SplittingColumns
