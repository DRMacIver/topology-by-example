/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.PFAModelOCA
import all TopologyByExample.Forcing.OstaszewskiModels.Runs
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.OstaszewskiFull.RandomDigits
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.Internal.Club
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The splitting diamond after adding uncountably many random reals

Let `κ ≥ ℵ₁` be a cardinal of a transitive model `V`. The splitting diamond holds after adding `κ`
random reals to `V`, without any assumption on `V`.

Let a family of finite sets, as in the principle, be given in the extension. Only the finite subsets
of `δ` matter at `δ`, and the corresponding part of a name of the family uses countably many
coordinates. So for each `δ < ω₁` there is an ordinal `b δ > δ` such that the random reals `r δ k`
with the indices `(b δ, k)`, for `k < ω`, have no digits at these coordinates. The colour of `n` at
`δ` is the least `k` for which `r δ k` takes the value `1` at `n`.

Let `A` be a set of countable ordinals. The indices `(β, k)` whose digits are used by the name of
`A ∩ δ` have `β < δ`, for all `δ` in a closed unbounded set. For such `δ` let `X` be the set of the
numbers chosen by `A` at `δ`. The set `D k` of the members of `X` whose colour is not less than `k`
belongs to a submodel over which `r δ k` is random. If `X` is infinite, then by induction all sets
`D k` are infinite, and infinitely many members of `D k` have the colour `k`.

The theorem for `κ > ℵ₁` is due to Moore, Hrušák and Džamonja.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomDiamond

open TransitiveModel SplittingCompacta Runs

section Coordinates

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ π ρ J : ZFSet.{u}}

/-- If each member of `J` is related to at most one member of `D`, then the set of the members of
`D` related to a member of `J` is not larger than `J`. -/
private theorem hasInjectionIn_related {D J μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hJ : J ∈ M) (hμ : μ ∈ M) (hR : Definable2 M R)
    (hu : ∀ x ∈ J, ∀ d ∈ D, ∀ d' ∈ D, R d x → R d' x → d = d') (hJμ : HasInjectionIn M J μ)
    {E : ZFSet.{u}} (hE : E ∈ M) (hED : E ⊆ D) (hER : ∀ d ∈ E, ∃ x ∈ J, R d x) :
    HasInjectionIn M E μ := by
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable hE hJ hR hER
  refine hasInjectionIn_trans hE hJ hμ ⟨s, hs, hsf, fun a ha b hb y hy h₁ h₂ ↦ ?_⟩ hJμ
  have h₃ := h a ha
  have h₄ := h b hb
  rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₁] at h₃
  rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₂] at h₄
  exact hu y hy a (hED ha) b (hED hb) h₃ h₄

/-- The digits of only boundedly many blocks of reals meet a countable set. -/
private theorem exists_bound (hκ : κ ∈ M) (hπ : π ∈ M)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) (hρ : ρ ∈ M)
    (hρi : IsInjection (ZFSet.prod (aleph1In M) ZFSet.omega) κ ρ) (hJ : J ∈ M) (hJκ : J ⊆ κ)
    (hJc : IsCountableIn M J) : ∃ γ ∈ aleph1In M, ∀ β ∈ aleph1In M, (∃ k ∈ ZFSet.omega, ∃ i ∈ κ,
      ∃ n ∈ ZFSet.omega, ∃ x ∈ J, ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧
        ZFSet.pair (ZFSet.pair i n) x ∈ π) → β ∈ γ := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hO : aleph1In M ∈ M := aleph1In_mem
  have hS : ZFSet.sep (fun β ↦ ∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ J,
      ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π) (aleph1In M) ∈ M :=
    sep_mem_of_definable (by zfdef) hO
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hS ZFSet.sep_subset
    (hasInjectionIn_related (R := fun β x ↦ ∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π) hJ hω (by zfdef)
      (by
        rintro x hx β hβ β' hβ' ⟨k, hk, i, hi, n, hn, hki, h⟩ ⟨k', hk', i', hi', n', hn', hki', h'⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) _
          (ZFSet.pair_mem_prod.mpr ⟨hi', hn'⟩) x (hJκ hx) h h')
        exact (ZFSet.pair_inj.mp (hρi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hβ, hk⟩) _
          (ZFSet.pair_mem_prod.mpr ⟨hβ', hk'⟩) i hi hki hki')).1) hJc hS
      ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨-, k, hk, i, hi, n, hn, x, hx, h₁, h₂⟩ := ZFSet.mem_sep.mp hβ
        exact ⟨x, hx, k, hk, i, hi, n, hn, h₁, h₂⟩)
  exact ⟨γ, hγ, fun β hβ h ↦ hb β (ZFSet.mem_sep.mpr ⟨hβ, h⟩)⟩

/-- **Fresh indices.** Let `J` assign to each countable ordinal a countable set of coordinates.
There are indices `ι (δ, k)` of random reals, for `δ < ω₁` and `k < ω`, whose digits avoid the set
`J δ`. For each other such assignment `R` and almost all `δ` the digits also avoid the sets `R ξ`,
for `ξ < δ`. -/
theorem exists_fresh_indices (hκ : κ ∈ M) (h1 : aleph1In M ⊆ κ) (hπ : π ∈ M)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) (hJ : J ∈ M)
    (hJc : ∀ δ ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun x ↦ ZFSet.pair δ x ∈ J) κ)) :
    ∃ ι ∈ M, ZFSet.IsFunc (ZFSet.prod (aleph1In M) ZFSet.omega) κ ι ∧
      (∀ δ k k' i, ZFSet.pair (ZFSet.pair δ k) i ∈ ι → ZFSet.pair (ZFSet.pair δ k') i ∈ ι →
        k = k') ∧
      (∀ δ k i n x, ZFSet.pair (ZFSet.pair δ k) i ∈ ι → ZFSet.pair (ZFSet.pair i n) x ∈ π →
        ZFSet.pair δ x ∉ J) ∧
      ∀ R ∈ M, (∀ ξ ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun x ↦ ZFSet.pair ξ x ∈ R) κ)) →
        ∃ E ∈ M, IsClubIn M E ∧ ∀ δ ∈ E, ∀ ξ ∈ δ, ∀ k i n x,
          ZFSet.pair (ZFSet.pair δ k) i ∈ ι → ZFSet.pair (ZFSet.pair i n) x ∈ π →
            ZFSet.pair ξ x ∉ R := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hO : aleph1In M ∈ M := aleph1In_mem
  have hZ := prod_mem hO hω
  obtain ⟨ρ, hρ, hρi⟩ : HasInjectionIn M (ZFSet.prod (aleph1In M) ZFSet.omega) κ :=
    hasInjectionIn_trans hZ hO hκ (hasInjectionIn_infinite_ord_prod_omega hO isOrdinal_aleph1In
      omega_subset_aleph1In) (hasInjectionIn_of_subset hO h1)
  have hbd {R : ZFSet.{u}} (hR : R ∈ M)
      (hRc : ∀ ξ ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun x ↦ ZFSet.pair ξ x ∈ R) κ))
      {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : ∃ γ ∈ aleph1In M, ∀ β ∈ aleph1In M,
        (∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
          ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
            ZFSet.pair ξ x ∈ R) → β ∈ γ := by
    have hξM := trans hO hξ
    obtain ⟨γ, hγ, h⟩ := exists_bound hκ hπ hπi hρ hρi (sep_mem_of_definable (by zfdef) hκ)
      ZFSet.sep_subset (hRc ξ hξ)
    exact ⟨γ, hγ, fun β hβ ⟨k, hk, i, hi, n, hn, x, hx, h₁, h₂, h₃⟩ ↦
      h β hβ ⟨k, hk, i, hi, n, hn, x, ZFSet.mem_sep.mpr ⟨hx, h₃⟩, h₁, h₂⟩⟩
  -- The new block of `δ`.
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable (M := M) (P := fun δ β ↦ δ ∈ β ∧
    ¬ ∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
      ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
        ZFSet.pair δ x ∈ J) hO hO (by zfdef) fun δ hδ ↦ by
    obtain ⟨γ, hγ, h⟩ := hbd hJ hJc hδ
    have hβ := union_mem_aleph1In (succ_mem_aleph1 hδ) hγ
    refine ⟨_, hβ, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_iff.mpr (.inl rfl))), fun hk ↦ ?_⟩
    exact ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (.inr (h _ hβ hk)))
  let ι := ZFSet.sep (fun w ↦ ∃ δ ∈ aleph1In M, ∃ k ∈ ZFSet.omega, ∃ i ∈ κ,
    w = ZFSet.pair (ZFSet.pair δ k) i ∧ ∃ β ∈ aleph1In M, ZFSet.pair δ β ∈ b ∧
      ZFSet.pair (ZFSet.pair β k) i ∈ ρ) (ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) κ)
  have hm {δ k i : ZFSet.{u}} : ZFSet.pair (ZFSet.pair δ k) i ∈ ι ↔ δ ∈ aleph1In M ∧
      k ∈ ZFSet.omega ∧ i ∈ κ ∧ ZFSet.pair (ZFSet.pair (apply b δ) k) i ∈ ρ := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, δ', hδ, k', hk, i', hi, he, β, -, hβ, h⟩
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hδ, hk, hi, by rwa [apply_eq_of_mem (isFunction_of_isFunc hbf) hβ]⟩
    · exact fun ⟨hδ, hk, hi, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hk⟩, hi⟩,
        δ, hδ, k, hk, i, hi, rfl, _, apply_mem_codomain hbf hδ,
        pair_apply_mem (isFunction_of_isFunc hbf) ((dom_eq_of_isFunc hbf).symm ▸ hδ), h⟩
  refine ⟨ι, sep_mem_of_definable (by zfdef) (prod_mem hZ hκ), ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩,
    fun δ k k' i h h' ↦ ?_, fun δ k i n x h hx hJx ↦ ?_, fun R hR hRc ↦ ?_⟩
  · obtain ⟨δ, hδ, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨i, hi, hu⟩ := hρi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hbf hδ, hk⟩)
    exact ⟨i, hm.mpr ⟨hδ, hk, (ZFSet.pair_mem_prod.mp (hρi.1.1 hi)).2, hi⟩,
      fun j hj ↦ hu j (hm.mp hj).2.2.2⟩
  · obtain ⟨hδ, hk, hi, h⟩ := hm.mp h
    obtain ⟨-, hk', -, h'⟩ := hm.mp h'
    have hβ := apply_mem_codomain hbf hδ
    exact (ZFSet.pair_inj.mp (hρi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hβ, hk⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hβ, hk'⟩) i hi h h')).2
  · obtain ⟨hδ, hk, hi, h⟩ := hm.mp h
    obtain ⟨hz, hxκ⟩ := ZFSet.pair_mem_prod.mp (hπi.1.1 hx)
    exact (hbs δ hδ).2 ⟨k, hk, i, hi, n, (ZFSet.pair_mem_prod.mp hz).2, x, hxκ, h, hx, hJx⟩
  · obtain ⟨E, hE, hEc, h⟩ := exists_club_closed (M := M) (R := fun ξ γ ↦
      ∀ β ∈ aleph1In M, (∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
        ZFSet.pair (ZFSet.pair β k) i ∈ ρ ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
          ZFSet.pair ξ x ∈ R) → β ∈ γ) (by zfdef) fun ξ hξ ↦ hbd hR hRc hξ
    refine ⟨E, hE, hEc, fun δ hδ ξ hξ k i n x hki hx hξx ↦ ?_⟩
    have hδ1 := hEc.1 hδ
    obtain ⟨-, hk, hi, h'⟩ := hm.mp hki
    obtain ⟨hz, hxκ⟩ := ZFSet.pair_mem_prod.mp (hπi.1.1 hx)
    have hβ := apply_mem_codomain hbf hδ1
    obtain ⟨γ, hγ, -, γ', hγ', hb'⟩ := (h δ hδ).2 ξ hξ
    have hd := hb' _ hβ ⟨k, hk, i, hi, n, (ZFSet.pair_mem_prod.mp hz).2, x, hxκ, h', hx, hξx⟩
    have ho := (isOrdinal_aleph1In (M := M)).mem hδ1
    have hlt := ho.isTransitive.mem_trans hd (ho.isTransitive.mem_trans hγ' hγ)
    exact ZFSet.mem_irrefl _ (ho.isTransitive.mem_trans (hbs δ hδ1).1 hlt)

end Coordinates

/-- **Countable supports.** Let `C` be a set of the extension which assigns finite sets of countable
ordinals to each `δ < ω₁` and each number. There is an assignment `J` of countable sets of
coordinates in the ground model such that the finite subsets of `δ` assigned to `δ` are computed in
the extension by the coordinates in `W` if `J δ` is contained in `W`. -/
theorem exists_countable_supports (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hωκ : ZFSet.omega ⊆ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G)
    {C : ZFSet.{u}} (hC : C ∈ (M.extend _ hG).carrier) :
    ∃ J ∈ M.carrier, (∀ δ ∈ aleph1In M.carrier,
        IsCountableIn M.carrier (ZFSet.sep (fun x ↦ ZFSet.pair δ x ∈ J) κ)) ∧
      (∀ δ ∈ aleph1In M.carrier, ∀ x ∈ ZFSet.omega, ZFSet.pair δ x ∈ J) ∧
      ∀ δ ∈ aleph1In M.carrier, ∀ W, ∀ (hW : W ∈ M.carrier) (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ),
        (∀ x ∈ κ, ZFSet.pair δ x ∈ J → x ∈ W) →
        ∃ T ∈ (M.extend (randomPoset M.carrier W hW hωW)
            ((randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG)).carrier,
          ∀ n ∈ ZFSet.omega, ∀ s ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), s ⊆ δ →
            (Tr T δ n s ↔ Tr C δ n s) := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hΦ := b3FinSubsetsIn_mem hO
  set Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier) with hΦdef
  let O := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega Φ)
  have hOM : O ∈ M.carrier := prod_mem hO (prod_mem hω hΦ)
  obtain ⟨S, hS, hSc, hSW⟩ := exists_supports M hκ hωκ hG hOM (inter_mem hC (hsub hOM))
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  let J := ZFSet.sep (fun w ↦ ∃ δ ∈ aleph1In M.carrier, ∃ x ∈ κ, w = ZFSet.pair δ x ∧
    (x ∈ ZFSet.omega ∨ ∃ n ∈ ZFSet.omega, ∃ s ∈ Φ, s ⊆ δ ∧
      ZFSet.pair (ZFSet.pair δ (ZFSet.pair n s)) x ∈ S)) (ZFSet.prod (aleph1In M.carrier) κ)
  have hJ : J ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hO hκ)
  have hJm {δ x : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) (hx : x ∈ κ) : ZFSet.pair δ x ∈ J ↔
      (x ∈ ZFSet.omega ∨ ∃ n ∈ ZFSet.omega, ∃ s ∈ Φ, s ⊆ δ ∧
        ZFSet.pair (ZFSet.pair δ (ZFSet.pair n s)) x ∈ S) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, δ', -, x', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, hx⟩, δ, hδ, x, hx, rfl, h⟩
  have hJc (δ : ZFSet.{u}) (hδ : δ ∈ aleph1In M.carrier) :
      IsCountableIn M.carrier (ZFSet.sep (fun x ↦ ZFSet.pair δ x ∈ J) κ) := by
    have hδM := trans hO hδ
    have hF := b3FinSubsetsIn_mem (M := M.carrier) hδM
    have hI := prod_mem (singleton_mem hδM) (prod_mem hω hF)
    have hIc : IsCountableIn M.carrier (ZFSet.prod {δ} (ZFSet.prod ZFSet.omega
        (b3FinSubsetsIn M.carrier δ))) :=
      isCountableIn_prod (singleton_mem hδM) (prod_mem hω hF) (isCountableIn_singleton hδM)
        (isCountableIn_prod hω hF isCountableIn_omega (isCountableIn_nsvFinSubsetsIn hδM
          (isCountableIn_of_mem_aleph1In hδ)))
    have hIO : ZFSet.prod {δ} (ZFSet.prod ZFSet.omega (b3FinSubsetsIn M.carrier δ)) ⊆ O := by
      intro z hz
      obtain ⟨d, hd, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain rfl := ZFSet.mem_singleton.mp hd
      obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hδM).mp hs
      exact ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hn, (mem_finSubsetsIn_iff hO).mpr
        ⟨fun _ h ↦ isOrdinal_aleph1In.isTransitive _ hδ (hs h), hf⟩⟩⟩
    have hU := CccPrecaliber.isCountableIn_biUnion (R := fun z x ↦ ZFSet.pair z x ∈ S) hI hκ hIc
      (by zfdef) fun z hz ↦ hSc z (hIO hz)
    have hUM : ZFSet.sep (fun x ↦ ∃ z ∈ ZFSet.prod {δ} (ZFSet.prod ZFSet.omega
        (b3FinSubsetsIn M.carrier δ)), ZFSet.pair z x ∈ S) κ ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) hκ
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hκ)
      (TransitiveModel.union_mem hω hUM) (fun x hx ↦ ?_)
      (isCountableIn_union hω hUM isCountableIn_omega hU)
    obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    rcases (hJm hδ hx).mp h with h | ⟨n, hn, s, hs, hsδ, h⟩
    · exact ZFSet.mem_union.mpr (.inl h)
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hx, _, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr ⟨hn, (mem_finSubsetsIn_iff hδM).mpr
          ⟨hsδ, ((mem_finSubsetsIn_iff hO).mp hs).2⟩⟩⟩, h⟩))
  refine ⟨J, hJ, hJc, fun δ hδ x hx ↦ (hJm hδ (hωκ hx)).mpr (.inl hx),
    fun δ hδ1 W hW hωW hWκ hJW ↦ ?_⟩
  have hδM := trans hO hδ1
  let I := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ Φ, z = ZFSet.pair δ (ZFSet.pair n s) ∧ s ⊆ δ)
    O
  have hI : I ∈ M.carrier := sep_mem_of_definable (by zfdef) hOM
  refine ⟨_, hSW I hI ZFSet.sep_subset W hW hωW hWκ fun z hz x hx hzx ↦ ?_,
    fun n hn s hs hsδ ↦ ?_⟩
  · obtain ⟨-, m, hm, s, hs, rfl, hsδ⟩ := ZFSet.mem_sep.mp hz
    exact hJW x hx ((hJm hδ1 hx).mpr (.inr ⟨m, hm, s, hs, hsδ, hzx⟩))
  · have hz : ZFSet.pair δ (ZFSet.pair n s) ∈ O :=
      ZFSet.pair_mem_prod.mpr ⟨hδ1, ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩⟩
    rw [Tr, Tr, ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hz]
    exact and_iff_left (ZFSet.mem_sep.mpr ⟨hz, n, hn, s, hs, rfl, hsδ⟩)

/-! ### The colouring -/

/-- The real with index `(δ, k)` takes the value `1` at `n`. -/
def Hit (κ π ι B δ k n : ZFSet.{u}) : Prop :=
  ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ k) i ∈ ι ∧ ∃ x ∈ B, ZFSet.pair (ZFSet.pair i n) x ∈ π

/-- A nonempty definable set of natural numbers has a least member. -/
private theorem exists_least {p : ZFSet.{u} → Prop} (h : ∃ k ∈ ZFSet.omega, p k) :
    ∃ k ∈ ZFSet.omega, p k ∧ ∀ j ∈ k, ¬ p j := by
  classical
  have h' : ∃ k : ℕ, p (zfNat k) := by
    obtain ⟨k, hk, hp⟩ := h
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, hp⟩
  refine ⟨_, zfNat_mem_omega (Nat.find h'), Nat.find_spec h', fun j hj hp ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (Nat.find h')) hj)
  exact Nat.find_min h' (zfNat_mem_iff.mp hj) hp

/-- **The splitting diamond after adding uncountably many random reals.** If `κ ≥ ℵ₁` is a cardinal
of a transitive model, then the splitting diamond holds in the extension by `κ` random reals. -/
theorem _root_.TopologyByExample.Forcing.randomPoset_splittingDiamondIn_of_subset (M : CTM.{u})
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ)
    (h1 : aleph1In M.carrier ⊆ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    SplittingDiamondIn (M.extend _ hG).carrier := by
  have hccc : HasCCC M.carrier (randomPoset M.carrier κ hκ hωκ) := randomPoset_hasCCC hκ hωκ
  have e1 := ccc_aleph1In_eq M _ hccc hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO1 : IsCardinalIn M.carrier (aleph1In M.carrier) := isCardinalIn_aleph1In
  have hΦ := b3FinSubsetsIn_mem hO
  have eΦ : b3FinSubsetsIn (M.extend _ hG).carrier (aleph1In M.carrier) =
      b3FinSubsetsIn M.carrier (aleph1In M.carrier) := ZFSet.ext fun a ↦
    (mem_finSubsetsIn_iff (hsub hO)).trans (mem_finSubsetsIn_iff hO).symm
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hωκ
  have hB := ones_mem M hκ hωκ hG
  set B := ones M hκ hωκ G with hBdef
  intro C hC
  rw [e1, eΦ]
  set Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier) with hΦdef
  obtain ⟨J, hJ, hJc, hJω, hJW⟩ := exists_countable_supports M hκ hωκ hG hC
  obtain ⟨ι, hι, hιi, hιu, hιJ, hιR⟩ := exists_fresh_indices hκ h1 hπ hπi hJ hJc
  -- The colouring.
  have hκV := hsub hκ
  have hπV := hsub hπ
  have hιV := hsub hι
  have hωV := hsub hω
  have hOV := hsub hO
  have hCol := prod_mem hOV (prod_mem hωV hωV)
  let c := ZFSet.sep (fun w ↦ ∃ δ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
    w = ZFSet.pair δ (ZFSet.pair n l) ∧ ((Hit κ π ι B δ l n ∧ ∀ j ∈ l, ¬ Hit κ π ι B δ j n) ∨
      ((∀ j ∈ l, j ≠ j) ∧ ∀ j ∈ ZFSet.omega, ¬ Hit κ π ι B δ j n)))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hcV : c ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by unfold Hit; zfdef) hCol
  have hcm {δ n l : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega)
      (hl : l ∈ ZFSet.omega) : Tr c δ n l ↔
        ((Hit κ π ι B δ l n ∧ ∀ j ∈ l, ¬ Hit κ π ι B δ j n) ∨
          ((∀ j ∈ l, j ≠ j) ∧ ∀ j ∈ ZFSet.omega, ¬ Hit κ π ι B δ j n)) := by
    rw [Tr, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, δ', -, n', -, l', -, he, h⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩, δ, hδ, n, hn,
        l, hl, rfl, h⟩
  refine ⟨c, hcV, fun δ hδ n hn ↦ ?_, fun A hA hA1 E hE hEc ↦ ?_⟩
  · by_cases h : ∃ k ∈ ZFSet.omega, Hit κ π ι B δ k n
    · obtain ⟨l, hl, hh, hlt⟩ := exists_least h
      refine ⟨l, hl, (hcm hδ hn hl).mpr (.inl ⟨hh, hlt⟩), fun l' hl' h' ↦ ?_⟩
      rcases (hcm hδ hn hl').mp h' with ⟨hh', hlt'⟩ | ⟨-, hno⟩
      · rcases (isOrdinal_omega.mem hl').mem_trichotomous (isOrdinal_omega.mem hl) with h | h | h
        · exact (hlt _ h hh').elim
        · exact h
        · exact (hlt' _ h hh).elim
      · exact (hno l hl hh).elim
    · push Not at h
      refine ⟨∅, ZFSet.omega_zero, (hcm hδ hn ZFSet.omega_zero).mpr
        (.inr ⟨fun j hj ↦ (ZFSet.notMem_empty _ hj).elim, h⟩), fun l' hl' h' ↦ ?_⟩
      rcases (hcm hδ hn hl').mp h' with ⟨hh', -⟩ | ⟨he, -⟩
      · exact (h _ hl' hh').elim
      · exact (ZFSet.eq_empty _).mpr fun j hj ↦ he j hj rfl
  -- The coordinates used by a name of `A`, and a good `δ`.
  obtain ⟨R, hR, hRc, hRW⟩ := exists_supports M hκ hωκ hG hO hA hA1
  obtain ⟨E₁, hE₁, hE₁c, hE₁E⟩ := ccc_club_contains_ground_club M _ hccc hG hE hEc
  obtain ⟨E₂, hE₂, hE₂c, hE₂R⟩ := hιR R hR hRc
  obtain ⟨δ, hδ, -⟩ := (isClubIn_inter hE₁ hE₂ hE₁c hE₂c).2.1 _ omega_mem_aleph1In
  obtain ⟨hδ₁, hδ₂⟩ := ZFSet.mem_inter.mp hδ
  have hδ1 := hE₁c.1 hδ₁
  have hδM := trans hO hδ1
  have hδO : δ ⊆ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hδ1
  refine ⟨δ, hE₁E hδ₁, fun hinf ↦ ?_⟩
  have hιf := isFunction_of_isFunc hιi
  have hπf := isFunction_of_isFunc hπi.1
  -- The value of the real with index `(δ, k)`.
  have hidx {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ k) i ∈ ι :=
    let ⟨i, hi, _⟩ := hιi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ1, hk⟩)
    ⟨i, (ZFSet.pair_mem_prod.mp (hιi.1 hi)).2, hi⟩
  have hdig {i n : ZFSet.{u}} (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) :
      ∃ x ∈ κ, ZFSet.pair (ZFSet.pair i n) x ∈ π :=
    let ⟨x, hx, _⟩ := hπi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
    ⟨x, (ZFSet.pair_mem_prod.mp (hπi.1.1 hx)).2, hx⟩
  have hHit {k i n : ZFSet.{u}} (hi : i ∈ κ) (hki : ZFSet.pair (ZFSet.pair δ k) i ∈ ι)
      (hn : n ∈ ZFSet.omega) :
      Hit κ π ι B δ k n ↔ ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i := by
    obtain ⟨x, hx, hxi⟩ := hdig hi hn
    rw [one_mem_rndReal_iff_ones M hκ hωκ hπ hπi hG hi hn hxi hx]
    constructor
    · rintro ⟨i', -, hi', x', hx', h⟩
      obtain rfl := hιf.2 _ _ _ hki hi'
      exact hπf.2 _ _ _ hxi h ▸ hx'
    · exact fun h ↦ ⟨i, hi, hki, x, h, hxi⟩
  -- The numbers chosen at `δ` whose colour is not less than `k`.
  let D (k : ZFSet.{u}) := ZFSet.sep (fun n ↦ ChosenAt Φ C A δ n ∧ ∀ j ∈ k, ¬ Hit κ π ι B δ j n)
    ZFSet.omega
  have hsplit {k m : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hD : IsInfiniteSubOmega (D k))
      (hm : m ∈ ZFSet.omega) : (∃ n ∈ D k, m ∈ n ∧ Hit κ π ι B δ k n) ∧
        ∃ n ∈ D k, m ∈ n ∧ ¬ Hit κ π ι B δ k n := by
    obtain ⟨i, hi, hki⟩ := hidx hk
    have hiM := trans hκ hi
    let W := ZFSet.sep (fun x ↦ ∀ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i n) x ∉ π) κ
    have hW : W ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
    have hωW : ZFSet.omega ⊆ W := fun x hx ↦
      ZFSet.mem_sep.mpr
      ⟨hωκ hx, fun n _ h ↦ hιJ _ _ _ _ _ hki h (hJω _ hδ1 _ hx)⟩
    have hWκ : W ⊆ κ := ZFSet.sep_subset
    have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
    have hMN : M.carrier ⊆ (M.extend (randomPoset M.carrier W hW hωW) hGW).carrier :=
      subset_genericExtension _ hGW.one_mem
    obtain ⟨T, hT, hTC⟩ := hJW δ hδ1 W hW hωW hWκ fun x hx hδx ↦
      ZFSet.mem_sep.mpr ⟨hx, fun n _ h ↦ hιJ _ _ _ _ _ hki h hδx⟩
    have hAN := hRW δ hδM hδO W hW hωW hWκ fun ξ hξ x hx hξx ↦
      ZFSet.mem_sep.mpr ⟨hx, fun n _ h ↦ hE₂R δ hδ₂ ξ hξ k i n x hki h hξx⟩
    have hBN := ones_mem M hW hωW hGW
    have hD' : D k ∈ (M.extend (randomPoset M.carrier W hW hωW) hGW).carrier := by
      have hωN := hMN hω
      have hκN := hMN hκ
      have hπN := hMN hπ
      have hιN := hMN hι
      have hΦN := hMN hΦ
      have hδN := hMN hδM
      have hkN := trans hωN hk
      have he : D k = ZFSet.sep (fun n ↦ (∃ s ∈ Φ, ZFSet.pair δ (ZFSet.pair n s) ∈ T ∧
          s ⊆ A ∩ δ) ∧ ∀ j ∈ k, ¬ ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ j) i ∈ ι ∧
            ∃ x ∈ ones M hW hωW ((randomInclusion hκ hωκ hW hωW hWκ).preimage G),
              ZFSet.pair (ZFSet.pair i n) x ∈ π) ZFSet.omega := by
        refine ZFSet.ext fun n ↦ ?_
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun hn ↦ and_congr (exists_congr fun s ↦ and_congr_right fun hs ↦ ?_)
          (forall₂_congr fun j hj ↦ not_congr ?_)
        · constructor
          · exact fun ⟨h, h₁, h₂⟩ ↦ ⟨(hTC n hn s hs h₂).mpr h,
              fun x hx ↦ ZFSet.mem_inter.mpr ⟨h₁ hx, h₂ hx⟩⟩
          · exact fun ⟨h, h₁⟩ ↦
              have h₂ := fun x hx ↦ (ZFSet.mem_inter.mp (h₁ hx)).2
              ⟨(hTC n hn s hs h₂).mp h, fun x hx ↦ (ZFSet.mem_inter.mp (h₁ hx)).1, h₂⟩
        · have hjω := isOrdinal_omega.isTransitive _ hk hj
          obtain ⟨i', hi', hji⟩ := hidx hjω
          obtain ⟨x, hx, hxi⟩ := hdig hi' hn
          have hne : i' ≠ i := by
            rintro rfl
            obtain rfl := hιu _ _ _ _ hji hki
            exact ZFSet.mem_irrefl _ hj
          have hxW : x ∈ W := ZFSet.mem_sep.mpr ⟨hx, fun n' hn' h ↦ hne
            (ZFSet.pair_inj.mp (hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩) _
              (ZFSet.pair_mem_prod.mpr ⟨hi, hn'⟩) x hx hxi h)).1⟩
          rw [hHit hi' hji hn, one_mem_rndReal_iff M hκ hωκ hπ hπi hG hW hωW hWκ hi' hn hxi hxW]
          constructor
          · exact fun h ↦ ⟨i', hi', hji, x, h, hxi⟩
          · rintro ⟨i₂, -, hi₂, x₂, hx₂, h⟩
            obtain rfl := hιf.2 _ _ _ hji hi₂
            exact hπf.2 _ _ _ hxi h ▸ hx₂
      rw [he]
      exact sep_mem_of_definable (by zfdef) hωN
    obtain ⟨⟨n, hn, hmn, h⟩, n', hn', hmn', h'⟩ := rndReal_splits M hκ hωκ hπ hπi hG hW hωW hWκ hi
      (fun n hn h ↦ by
        obtain ⟨x, hx, hxi⟩ := hdig hi hn
        rw [apply_eq_of_mem hπf hxi] at h
        exact (ZFSet.mem_sep.mp h).2 n hn hxi) hD' hD hm
    exact ⟨⟨n, hn, hmn, (hHit hi hki (hD.1 hn)).mpr h⟩, n', hn', hmn',
      fun h ↦ h' ((hHit hi hki (hD.1 hn')).mp h)⟩
  have hinfD (k : ℕ) : IsInfiniteSubOmega (D (zfNat k)) := by
    induction k with
    | zero =>
      refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, h⟩ := hinf m hm
      exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, h, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩, hmn⟩
    | succ k ih =>
      refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, h⟩ := (hsplit (zfNat_mem_omega k) ih hm).2
      obtain ⟨hnω, hc, hlt⟩ := ZFSet.mem_sep.mp hn
      refine ⟨n, ZFSet.mem_sep.mpr ⟨hnω, hc, fun j hj ↦ ?_⟩, hmn⟩
      rcases ZFSet.mem_insert_iff.mp (show j ∈ insert (zfNat k) (zfNat k) from hj) with rfl | hj
      · exact h
      · exact hlt j hj
  intro l hl m hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨n, hn, hmn, h⟩ := (hsplit hl (hinfD k) hm).1
  obtain ⟨hnω, hc, hlt⟩ := ZFSet.mem_sep.mp hn
  exact ⟨n, hnω, hmn, (hcm hδ1 hnω hl).mpr (.inl ⟨h, hlt⟩), hc⟩

/-- If `κ > ℵ₁` is a cardinal of a transitive model, then the splitting diamond holds in the
extension by `κ` random reals. -/
theorem _root_.TopologyByExample.Forcing.randomPoset_splittingDiamondIn (M : CTM.{u})
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ)
    (h1 : aleph1In M.carrier ∈ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    SplittingDiamondIn (M.extend _ hG).carrier :=
  randomPoset_splittingDiamondIn_of_subset M hκ hωκ hcard (hcard.1.isTransitive _ h1) hG

/-- The splitting diamond holds after adding `ℵ₁` random reals to any transitive model. -/
theorem _root_.TopologyByExample.Forcing.randomAleph1_splittingDiamondIn (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier (aleph1In M.carrier) aleph1In_mem
      omega_subset_aleph1In) G) : SplittingDiamondIn (M.extend _ hG).carrier :=
  randomPoset_splittingDiamondIn_of_subset M aleph1In_mem _ isCardinalIn_aleph1In (fun _ h ↦ h) hG

/-- The splitting diamond holds after adding `ℵ₂` random reals to any transitive model. -/
theorem _root_.TopologyByExample.Forcing.randomAleph2_splittingDiamondIn (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph2 M) G) :
    SplittingDiamondIn (M.extend _ hG).carrier :=
  randomPoset_splittingDiamondIn M aleph2In_mem _ isCardinalIn_aleph2In
    (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In) hG

end TopologyByExample.Forcing.RandomDiamond

assert_standard_axioms TopologyByExample.Forcing.randomPoset_splittingDiamondIn_of_subset
assert_standard_axioms TopologyByExample.Forcing.randomAleph1_splittingDiamondIn
