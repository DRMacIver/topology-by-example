/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.Bit
public import TopologyByExample.Forcing.CompactnessFails.Late
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.FSRandom.BoundingStep
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Internal.NameSubset

/-!
# Bits from late stages catch rows

Consider a finite support iteration with `ω₁` stages below `δ`, each of which chooses one of two
incompatible conditions, such that only countably many of them lie below each smaller ordinal. Let
`A` be the set of the indices for which the first condition is chosen. Let `r` be a relation between
`ω₁` and a countable set `I` which belongs to the model of an earlier stage. Then in the model of
stage `δ` the rows of `r` catch the family of all rows with index outside `A`: for an unbounded set
`Y` of countable ordinals, the union `U` of the rows with index in `Y` belongs to an earlier model,
and so does the set `Z` of all indices of rows contained in `U`. The set `Z` contains `Y`, so that
it is unbounded, and by genericity some index in `Z` is not in `A`.

The continuum hypothesis is not used. In
`TopologyByExample.Forcing.exists_catches_rowsOff` a set `A` with this property is obtained from it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {S δ e : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The value `v` is chosen at the stage with index `ξ`. -/
@[expose] def Chosen (e : ZFSet.{u}) (G : Set ZFSet.{u}) (ξ v : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, ∃ α, ZFSet.pair ξ α ∈ e ∧ ZFSet.pair α v ∈ p

/-- Each unbounded set of indices from an earlier model contains an index with a given value. -/
theorem exists_chosen (h : LateSequence M.carrier S δ e)
    (hG : IsGeneric (B.poset (B.index_lt h.stage)) G) {β Z v : ZFSet.{u}} (hβ : β ∈ δ)
    (hK : IsGeneric (B.poset (B.index_of_mem (B.index_lt h.stage) hβ)) (B.res G β))
    (hZ : Z ∈ (M.extend _ hK).carrier) (hZs : Z ⊆ aleph1In M.carrier)
    (hZu : ∀ a ∈ aleph1In M.carrier, ∃ ξ ∈ Z, a ∈ ξ) (hv : v ∈ aleph1In M.carrier) :
    ∃ ξ ∈ Z, Chosen e G ξ v := by
  have hi := B.index_lt h.stage
  have hδo := B.index_ordinal hi
  have hδM := B.index_mem hi
  have hiβ := B.index_of_mem hi hβ
  have hβδ := hδo.isTransitive _ hβ
  obtain ⟨σ, hσ, hσn, rfl⟩ := hZ
  by_contra! hno
  have hvM := trans aleph1In_mem hv
  -- Some condition forces that the value does not occur.
  have hT : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ∀ p ∈ ρ 1, ∀ α ∈ ρ 4,
      ZFSet.pair ξ α ∈ ρ 3 → ZFSet.pair α (ρ 0) ∉ p) :=
    PureDelta0.ball 2 (PureDelta0.ball 2 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.pair_mem 0 3 1).not)))
  have hσn' : IsName (B.poset hi).P σ := isName_of_subset (Book.domain_mono hi hiβ hβδ) hσn
  obtain ⟨E, -, hE, hEt⟩ := exists_forcing_relation M (B.poset hi) (names := [σ])
    (consts := [e, δ]) hT.toPureFormula (singleton_mem hvM)
    (by simpa using ⟨hσ, hσn'⟩) (by simpa using ⟨h.mem, hδM⟩)
  have hv1 : v ∈ ({v} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hval (H : Set ZFSet.{u}) : val H σ = val (B.res H β) σ := val_eq_of_inter_eq rfl hσn
  obtain ⟨p₀, hp₀G, hp₀E⟩ := (hEt G hG v hv1).mp (by
    intro ξ hξ p hp α _ hξα hα
    change ξ ∈ val G σ at hξ
    rw [hval G] at hξ
    exact hno ξ hξ ⟨p, (ZFSet.mem_sep.mp hp).2, α, hξα, hα⟩)
  have hp₀ := hG.subset hp₀G
  obtain ⟨hp₀M, hp₀s, hp₀i, hp₀f⟩ := (mem_fsDomain hδM).mp hp₀
  -- Choose a later stage outside the support of the condition.
  obtain ⟨γ, hγ, hpγ⟩ := h.exists_bound (dom_mem hp₀M)
    (isCountableIn_of_isFiniteIn (dom_mem hp₀M) hp₀f) fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hp₀s hy)).1
  obtain ⟨γ', hγ', hγγ', hβγ'⟩ : ∃ γ' ∈ δ, γ ⊆ γ' ∧ β ⊆ γ' := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem hγ) (hδo.mem hβ) with h | rfl | h
    exacts [⟨β, hβ, (hδo.mem hβ).isTransitive _ h, fun _ h ↦ h⟩, ⟨γ, hγ, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨γ, hγ, fun _ h ↦ h, (hδo.mem hγ).isTransitive _ h⟩]
  obtain ⟨a, ha, hl⟩ := h.late γ' hγ'
  obtain ⟨ξ, hξ, haξ⟩ := hZu a ha
  obtain ⟨α, hα, -, hξα⟩ := h.exists_value (hZs hξ)
  have hαγ := hl ξ α hξα haξ
  have hiγ := B.index_of_mem hi hγ'
  have hγδ := hδo.isTransitive _ hγ'
  have hp₀γ : p₀ ∈ fsDomain M.carrier γ' :=
    (mem_fsDomain_iff_dom_subset (B.index_mem hiγ) hδM hγδ).mpr ⟨hp₀, fun x hx ↦ hγγ' (hpγ hx)⟩
  have hiα := B.index_of_mem hi hα
  have hα2 := B.index_subset hi hα
  have hγα : γ' ⊆ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem hα) (hδo.mem hγ') with h | rfl | h
    exacts [(hαγ h).elim, fun _ h ↦ h, (hδo.mem hα).isTransitive _ h]
  have hp₀α := Book.domain_mono hiα hiγ hγα hp₀γ
  -- Add the value at this stage.
  let q := insert (ZFSet.pair α v) p₀
  have hiα' := B.index_succ hα2
  have hαδ : insert α α ⊆ δ := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hα, hδo.isTransitive _ hα hx]
  have hqα : q ∈ fsDomain M.carrier (insert α α) :=
    (fsIter_succ_extend_le (book := B.f) hα2 hp₀α hv).1
  have hq : q ∈ fsDomain M.carrier δ := Book.domain_mono hi hiα' hαδ hqα
  have hqr : restrict q α = p₀ := Book.restrict_insert B hα2 hp₀α hv hqα
  have hqle : (B.poset hi).Le q p₀ :=
    hqr ▸ Book.le_restrict hi hiα (hδo.isTransitive _ hα) hq
  have hqβ : restrict q β = restrict p₀ β := by
    ext z
    rw [mem_restrict, mem_restrict]
    refine ⟨fun ⟨hz, x, hx, y, hxy⟩ ↦ ⟨?_, x, hx, y, hxy⟩,
      fun ⟨hz, h⟩ ↦ ⟨ZFSet.mem_insert_of_mem _ hz, h⟩⟩
    rcases ZFSet.mem_insert_iff.mp hz with hz | hz
    · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hz.symm.trans hxy)
      exact (ZFSet.mem_irrefl _ (hγα (hβγ' hx))).elim
    · exact hz
  obtain ⟨H, hH, hqH, hHG⟩ := Book.exists_extend hi hiβ hβδ hK hq
    (hqβ ▸ Book.restrict_mem_res hi hiβ hβδ hG hp₀G)
  have hF := ((hE p₀ v).mp hp₀E).2.2 H hH (hH.upward hqH hp₀ hqle)
  refine hF ξ ?_ q (ZFSet.mem_sep.mpr ⟨hq, hqH⟩) α hα hξα (ZFSet.mem_insert _ _)
  change ξ ∈ val H σ
  rwa [hval, hHG]

/-- At a stage which uses the relation `bitRel`, the two incompatible conditions are not both
chosen. -/
theorem not_chosen_both (h : LateSequence M.carrier S δ e)
    (hG : IsGeneric (B.poset (B.index_lt h.stage)) G) (hSg : ∀ α ∈ S, B.Good α)
    (hS : ∀ α ∈ S, ∀ (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}),
      IsGeneric (B.poset (B.index_lt hα)) K → B.rel hα K = bitRel (aleph1In M.carrier))
    {ξ : ZFSet.{u}} (h1 : Chosen e G ξ (zfNat 1)) (h2 : Chosen e G ξ (zfNat 2)) : False := by
  have hi := B.index_lt h.stage
  have hδo := B.index_ordinal hi
  obtain ⟨p, hp, α, hξα, hα⟩ := h1
  obtain ⟨q, hq, α', hξα', hα'⟩ := h2
  obtain rfl := (isFunction_of_isFunc h.func.1).2 _ _ _ hξα hξα'
  obtain ⟨hαδ, hαS⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (h.func.1.1 hξα)).2
  have hα2 := B.index_subset hi hαδ
  have hiα := B.index_lt hα2
  have hiα' := B.index_succ hα2
  have hs : insert α α ⊆ δ := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hαδ, hδo.isTransitive _ hαδ hx]
  have hG' := Book.res_generic hi hiα' hs hG
  have hK := Book.res_generic hi hiα (hδo.isTransitive _ hαδ) hG
  have hpr := Book.restrict_mem_res hi hiα' hs hG hp
  have hqr := Book.restrict_mem_res hi hiα' hs hG hq
  have hval {p v : ZFSet.{u}} (hp : p ∈ G) (h : ZFSet.pair α v ∈ p) :
      α ∈ dom (restrict p (insert α α)) ∧ apply (restrict p (insert α α)) α = v := by
    have hm : ZFSet.pair α v ∈ restrict p (insert α α) :=
      mem_restrict.mpr ⟨h, α, ZFSet.mem_insert _ _, v, rfl⟩
    have hd := Book.restrict_mem_domain hi hiα' hs (hG.subset hp)
    exact ⟨mem_dom.mpr ⟨v, hm⟩,
      apply_eq_of_mem ((mem_fsDomain (B.index_mem hiα')).mp hd).2.2.1 hm⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG'.directed hpr hqr
  have hrK : restrict r α ∈ B.res G α := by
    have h := Book.restrict_mem_res hiα' hiα (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG' hr
    rwa [Book.res_res hiα' hiα fun _ h ↦ ZFSet.mem_insert_of_mem _ h] at h
  have hbit {p v : ZFSet.{u}} (hp : p ∈ G) (h : ZFSet.pair α v ∈ p) (hv : IsBit v)
      (hle : (B.poset hiα').Le r (restrict p (insert α α))) : apply r α = v := by
    have hr := Book.rel_of_le hα2 (hSg α hαS) hK hle (hval hp h).1 hrK
    rw [(hval hp h).2, hS α hαS hα2 _ hK] at hr
    exact (mem_bitRel.mp hr).2.2 hv
  have he := (hbit hp hα (.inl rfl) hrp).symm.trans (hbit hq hα' (.inr rfl) hrq)
  have hm : zfNat.{u} 1 ∈ zfNat 2 := by simp [zfNat]
  rw [he] at hm
  exact ZFSet.mem_irrefl _ hm

/-- If all stages in `S` use the relation `bitRel`, then the rows of a relation from an earlier
model catch the family of the rows whose index is not in some unbounded set `A`. -/
theorem exists_catches_rowsOff_of_late (h : LateSequence M.carrier S δ e)
    (hG : IsGeneric (B.poset (B.index_lt h.stage)) G) (hSg : ∀ α ∈ S, B.Good α)
    (hS : ∀ α ∈ S, ∀ (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}),
      IsGeneric (B.poset (B.index_lt hα)) K → B.rel hα K = bitRel (aleph1In M.carrier))
    {γ I r : ZFSet.{u}} (hγ : γ ∈ δ)
    (hK : IsGeneric (B.poset (B.index_of_mem (B.index_lt h.stage) hγ)) (B.res G γ))
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) (hr : r ∈ (M.extend _ hK).carrier) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In M.carrier ∧
      (∀ β ∈ aleph1In M.carrier, ∃ ξ ∈ A, β ∈ ξ) ∧
      Catches (aleph1In M.carrier) r (rowsOff (aleph1In M.carrier) I r A)
        (M.extend _ hG).carrier := by
  have hi := B.index_lt h.stage
  have hδo := B.index_ordinal hi
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hbit (n : ℕ) : zfNat.{u} n ∈ aleph1In M.carrier :=
    omega_subset_aleph1In (zfNat_mem_omega n)
  have hgN : genericSet (B.poset hi) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension (B.poset hi) hG.toIsFilter
  have hgm (p : ZFSet.{u}) : p ∈ genericSet (B.poset hi) G ↔ p ∈ G := mem_genericSet hG.subset
  have hKN {β : ZFSet.{u}} (hβ : β ∈ δ)
      (hK : IsGeneric (B.poset (B.index_of_mem hi hβ)) (B.res G β)) :
      (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    Book.extend_mono hi (B.index_of_mem hi hβ) (hδo.isTransitive _ hβ) hG hK
  have hD : Definable1 (M.extend _ hG).carrier (fun ξ ↦ Chosen e G ξ (zfNat 1)) := by
    refine (((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 5).and
      (PureDelta0.pair_mem 0 6 1)))).toDefinable1 (M := (M.extend _ hG).carrier)
        [genericSet (B.poset hi) G, δ, e, zfNat 1]
          (by simp [hgN, hMN (B.index_mem hi), hMN h.mem, hMN (trans hW (hbit 1))]))).of_iff
            fun ξ _ ↦ ⟨?_, ?_⟩
    · rintro ⟨p, hp, α, -, h1, h2⟩
      exact ⟨p, (hgm p).mp hp, α, h1, h2⟩
    · rintro ⟨p, hp, α, h1, h2⟩
      exact ⟨p, (hgm p).mpr hp, α,
        (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (h.func.1.1 h1)).2).1, h1, h2⟩
  refine ⟨ZFSet.sep (fun ξ ↦ Chosen e G ξ (zfNat 1)) (aleph1In M.carrier),
    sep_mem_of_definable hD (hMN hW), ZFSet.sep_subset, fun β hβ ↦ ?_, fun Y hY hYW hYu ↦ ?_⟩
  · -- The set `A` is unbounded.
    have hT : ZFSet.sep (β ∈ ·) (aleph1In M.carrier) ∈ M.carrier :=
      sep_mem_of_definable (((PureDelta0.mem 1 0).toDefinable1 (M := M.carrier) [β]
        (by simp [trans hW hβ])).of_iff fun _ _ ↦ Iff.rfl) hW
    obtain ⟨ξ, hξ, hc⟩ := exists_chosen h hG hγ hK (subset_genericExtension _ hK.one_mem hT)
      ZFSet.sep_subset (fun a ha ↦ by
        obtain ⟨b, hb, h1, h2⟩ : ∃ b ∈ aleph1In M.carrier, a ∈ b ∧ β ∈ b := by
          have hs := isLimitOrdinal_aleph1In (M := M.carrier)
          have ho := isOrdinal_aleph1In (M := M.carrier)
          rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem ha) (ho.mem hβ) with h | rfl | h
          · exact ⟨_, hs.2.2 β hβ, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
          · exact ⟨_, hs.2.2 a ha, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
          · exact ⟨_, hs.2.2 a ha, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, h2⟩, h1⟩) (hbit 1)
    obtain ⟨hξ, hβξ⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, hc⟩, hβξ⟩
  · -- The union of the rows belongs to an earlier model.
    have hU : ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I ∈ (M.extend _ hG).carrier :=
      sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
        (M := (M.extend _ hG).carrier) [Y, r] (by simp [hY, hKN hγ hK hr])).of_iff
          fun _ _ ↦ Iff.rfl) (hMN hI)
    obtain ⟨β, hβ, hKβ, hUβ⟩ := Book.no_new_limit hi h.ne_empty (fun _ ↦ h.succ_mem) omega_mem
      (fun _ h ↦ h) (fun _ ↦ h.exists_bound) hG hI hIc hU ZFSet.sep_subset
    obtain ⟨β', hβ', hββ', hγβ'⟩ : ∃ β' ∈ δ, β ⊆ β' ∧ γ ⊆ β' := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδo.mem hβ) (hδo.mem hγ) with h | rfl | h
      exacts [⟨γ, hγ, (hδo.mem hγ).isTransitive _ h, fun _ h ↦ h⟩,
        ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hδo.mem hβ).isTransitive _ h⟩]
    have hK' := Book.res_generic hi (B.index_of_mem hi hβ') (hδo.isTransitive _ hβ') hG
    have hUK := Book.stage_mono (B.index_of_mem hi hβ') (B.index_of_mem hi hβ) hββ' hK' hKβ hUβ
    have hrK := Book.stage_mono (B.index_of_mem hi hβ') (B.index_of_mem hi hγ) hγβ' hK' hK hr
    have hMK : M.carrier ⊆ (M.extend _ hK').carrier := subset_genericExtension _ hK'.one_mem
    generalize hUe : ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I = U at *
    have hZ : ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) (aleph1In M.carrier) ∈
        (M.extend _ hK').carrier := sep_mem_of_definable
      (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
        (M := (M.extend _ hK').carrier) [I, r, U] (by simp [hMK hI, hrK, hUK])).of_iff
          fun _ _ ↦ Iff.rfl) (hMK hW)
    obtain ⟨ξ, hξ, hc⟩ := exists_chosen h hG hβ' hK' hZ ZFSet.sep_subset (fun a ha ↦ by
      obtain ⟨ξ, hξ, haξ⟩ := hYu a ha
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦
        hUe ▸ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, haξ⟩) (hbit 2)
    obtain ⟨hξ, hrow⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨_, row_mem_rowsOff (I := I) (r := r) hξ fun hA ↦
      not_chosen_both h hG hSg hS (ZFSet.mem_sep.mp hA).2 hc, fun i hi ↦ ?_⟩
    obtain ⟨hi, hr⟩ := ZFSet.mem_sep.mp hi
    have hiU := hrow i hi hr
    rw [← hUe] at hiU
    exact (ZFSet.mem_sep.mp hiU).2

end TopologyByExample.Forcing.CompactnessFails
