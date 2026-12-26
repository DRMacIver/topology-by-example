/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepDecode
public import TopologyByExample.Forcing.CreatureTower.Selective
import all TopologyByExample.Forcing.CreatureTower.Selective
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer029

/-!
# The coideals of towers with ordinary and other stages are selective

Consider an iteration which prolongs a tower by different forcings, and suppose that the ordinary
stages are cofinal in each limit of stages. At a stage of uncountable cofinality every sequence of
sets of natural numbers comes from an earlier model, and the set added at an ordinary stage above
decides it. So the coideal of the tower is selective at all stages, although the sets added at the
other stages need not decide any sequence.

The proofs are those for the case in which all stages are ordinary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias PPointLimit CreatureTower ProperPreservation

variable {M : CTM.{u}} {κ E O : ZFSet.{u}} {S : CSIterSpec M κ} {γ ξ : ZFSet.{u}}
  {hγ : γ ∈ insert κ κ} {G : Set ZFSet.{u}}

/-- Below each member of `E`, the set `E` is empty, or has a largest element, or the set `O` is
cofinal. -/
@[expose] def SpacedBy (κ E O : ZFSet.{u}) : Prop := ∀ γ ∈ κ, γ ∈ E → (∀ ξ ∈ γ, ξ ∉ E) ∨
  (∃ ξ ∈ γ, ξ ∈ E ∧ ∀ ξ' ∈ γ, ξ' ∈ E → ξ' ⊆ ξ) ∨ ∀ c ∈ γ, ∃ ξ ∈ γ, ξ ∈ O ∧ c ∈ ξ

variable (hS : UsesSteps S E O)

include hS

/-- The set decoded from the coordinate `ξ` is read from a generic filter of a forcing which
prolongs the tower of the stage `ξ`. -/
theorem exists_coord (hG : IsGeneric (P S hγ) G) (hξ : ξ ∈ κ) (hξE : ξ ∈ E) (hξγ : ξ ∈ γ)
    (hH : SelectiveAt S E hξ) :
    let hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ
      ((csIter_isOrdinal S hγ).isTransitive _ hξγ) hG
    ∃ H, ∃ hH' : IsGeneric ((csIterStageQ M S hξ).eval hK) H,
      Prolongs (M.extend _ hK) ((csIterStageQ M S hξ).eval hK)
        (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem κ hξ))
          {p | p ∈ (P S (ZFSet.mem_insert_of_mem κ hξ)).P ∧ p ∈ G})) ∧
      ((M.extend _ hK).extend _ hH').carrier ⊆ (M.extend _ hG).carrier ∧
      (∃ p ∈ G, ∃ σ, ZFSet.pair ξ σ ∈ p) ∧
      coordSet (genericSet (P S hγ) G) ξ = read H :=
  let ⟨H, hH', _, h⟩ := exists_coord_read hS hG hξ hξE hξγ
  ⟨H, hH', hS.step ξ hξ hξE _ _ (hH _ _), h⟩

/-- The set decoded from an ordinary coordinate `ξ` is added over the model of the stage `ξ` by
the forcing for the tower of this stage, and this gives the model of the next stage. -/
theorem exists_coord_ordinary (hG : IsGeneric (P S hγ) G) (hξ : ξ ∈ κ) (hξO : ξ ∈ O)
    (hξγ : ξ ∈ γ) (hH : SelectiveAt S E hξ) :
    let hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ
      ((csIter_isOrdinal S hγ).isTransitive _ hξγ) hG
    ∃ H, ∃ hH' : IsGeneric (towerPoset (hH _ hK)) H,
      (∀ (hs : insert ξ ξ ∈ insert κ κ)
        (hJ : IsGeneric (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ G}),
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH').carrier) ∧
      ((M.extend _ hK).extend _ hH').carrier ⊆ (M.extend _ hG).carrier ∧
      coordSet (genericSet (P S hγ) G) ξ = towerSet (M.extend _ hK).carrier H := by
  intro hK
  have h := exists_coord_read hS hG hξ (hS.ordinary_subset hξO) hξγ
  dsimp only at h
  rw [(hS.ordinary ξ hξ hξO _ hK).trans (stepPoset_pos (hH _ hK))] at h
  obtain ⟨H, hH', h1, h2, -, h3⟩ := h
  exact ⟨H, hH', h1, h2, h3.trans (read_towerPoset hH')⟩

/-- The members of the tower are the decoded sets. -/
theorem mem_tower_iff (hG : IsGeneric (P S hγ) G)
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ)
    {T : ZFSet.{u}} : T ∈ tower (M.extend _ hG).carrier E (genericSet (P S hγ) G) ↔
      T = ZFSet.omega ∨ ∃ ξ ∈ γ, ξ ∈ E ∧ T = coordSet (genericSet (P S hγ) G) ξ := by
  have hg {p} : p ∈ genericSet (P S hγ) G ↔ p ∈ G := mem_genericSet hG.subset
  have hgN : genericSet (P S hγ) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  rw [mem_tower]
  constructor
  · rintro ⟨-, h | ⟨ξ, hξ, ⟨p, hp, σ, h⟩, rfl⟩⟩
    · exact .inl h
    · have hd := ((mem_csIterP S hγ).mp (hG.subset (hg.mp hp))).2.2.1 (mem_dom.mpr ⟨σ, h⟩)
      exact .inr ⟨ξ, hd, hξ, rfl⟩
  · rintro (rfl | ⟨ξ, hξγ, hξE, rfl⟩)
    · exact ⟨omega_mem, .inl rfl⟩
    · have hξ := csIter_subset_kappa S hγ hξγ
      obtain ⟨H, hH, hP, hsub, ⟨p, hp, σ, h⟩, he⟩ := exists_coord hS hG hξ hξE hξγ
        (hsel ξ hξ hξE hξγ)
      refine ⟨?_, .inr ⟨ξ, hξE, ⟨p, hg.mpr hp, σ, h⟩, rfl⟩⟩
      rw [he]
      exact hsub (hP.mem _ hH)

/-- The tower is decreasing modulo finite sets. -/
theorem coordSet_almostSubset {ξ' : ZFSet.{u}}
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ) (hG : IsGeneric (P S hγ) G)
    (hξγ : ξ ∈ γ) (hξE : ξ ∈ E) (hξγ' : ξ' ∈ γ) (hξE' : ξ' ∈ E) (h : ξ' ⊆ ξ) :
    AlmostSubset (coordSet (genericSet (P S hγ) G) ξ) (coordSet (genericSet (P S hγ) G) ξ') := by
  have hγo := csIter_isOrdinal S hγ
  rcases (hγo.mem hξγ').mem_trichotomous (hγo.mem hξγ) with hlt | rfl | hlt
  · have hξ := csIter_subset_kappa S hγ hξγ
    have hξ' := csIter_subset_kappa S hγ hξγ'
    have hsub := hγo.isTransitive _ hξγ
    have hsel' ξ₁ (hξ₁ : ξ₁ ∈ κ) (h : ξ₁ ∈ E) (h' : ξ₁ ∈ ξ) := hsel ξ₁ hξ₁ h (hsub h')
    have hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ hsub hG
    obtain ⟨H, hH, hP, -, -, he⟩ := exists_coord hS hG hξ hξE hξγ (hsel ξ hξ hξE hξγ)
    rw [he, ← coordSet_restrict hS (hδ := ZFSet.mem_insert_of_mem κ hξ) hsub hG hξ' hξE' hlt]
    have hT := (mem_tower_iff hS hK hsel').mpr (.inr ⟨ξ', hlt, hξE', rfl⟩)
    have hc := hsel ξ hξ hξE hξγ _ hK
    have hgN := genericSet_mem_genericExtension (P S (ZFSet.mem_insert_of_mem κ hξ))
      hK.toIsFilter
    refine hP.almost _ hH _ (mem_tower.mp hT).1 fun X hX ↦ ?_
    refine (hc.split X hX _ (mem_tower.mp hT).1).resolve_right fun h ↦ ?_
    obtain ⟨k, hk⟩ := nonempty_of_inf ((mem_positive.mp h).2.2 _ hT)
    exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hk).1).2 (ZFSet.mem_inter.mp hk).2
  · exact .of_subset fun _ h ↦ h
  · exact (ZFSet.mem_irrefl _ (h hlt)).elim

/-- The tower is directed. -/
theorem directed_tower
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ) (hG : IsGeneric (P S hγ) G) :
    Directed (M.extend _ hG).carrier
      (tower (M.extend _ hG).carrier E (genericSet (P S hγ) G)) := by
  have hγo := csIter_isOrdinal S hγ
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hinf {T : ZFSet.{u}} (hT : T ∈ tower (M.extend _ hG).carrier E (genericSet (P S hγ) G)) :
      IsInfiniteSubOmega T := by
    rcases (mem_tower_iff hS hG hsel).mp hT with rfl | ⟨ξ, hξγ, hξE, rfl⟩
    · exact ⟨fun _ h ↦ h, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
    · have hξ := csIter_subset_kappa S hγ hξγ
      obtain ⟨H, hH, hP, -, -, he⟩ := exists_coord hS hG hξ hξE hξγ (hsel ξ hξ hξE hξγ)
      exact he ▸ hP.inf _ hH
  refine ⟨tower_mem (hMN hS.mem) (genericSet_mem_genericExtension _ hG.toIsFilter),
    mem_tower.mpr ⟨omega_mem, .inl rfl⟩, fun _ ↦ hinf, fun T hT T' hT' ↦ ?_⟩
  rcases (mem_tower_iff hS hG hsel).mp hT with rfl | ⟨ξ, hξγ, hξE, rfl⟩
  · exact ⟨T', hT', .of_subset (hinf hT').1, .of_subset fun _ h ↦ h⟩
  rcases (mem_tower_iff hS hG hsel).mp hT' with rfl | ⟨ξ', hξγ', hξE', rfl⟩
  · exact ⟨_, hT, .of_subset fun _ h ↦ h, .of_subset (hinf hT).1⟩
  rcases (hγo.mem hξγ).mem_trichotomous (hγo.mem hξγ') with h | rfl | h
  · exact ⟨_, hT', coordSet_almostSubset hS hsel hG hξγ' hξE' hξγ hξE
      ((hγo.mem hξγ').isTransitive _ h), .of_subset fun _ h ↦ h⟩
  · exact ⟨_, hT, .of_subset fun _ h ↦ h, .of_subset fun _ h ↦ h⟩
  · exact ⟨_, hT, .of_subset fun _ h ↦ h, coordSet_almostSubset hS hsel hG hξγ hξE hξγ' hξE'
      ((hγo.mem hξγ).isTransitive _ h)⟩

/-- A countable set of stages below which all members of `E` lie gives a countable base. -/
private theorem base_of_countable
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ) (hG : IsGeneric (P S hγ) G)
    (hcof : ∀ c ∈ γ, ∃ ξ ∈ γ, ξ ∈ E ∧ c ∈ ξ) {C : ZFSet.{u}} (hC : C ∈ (M.extend _ hG).carrier)
    (hCc : IsCountableIn (M.extend _ hG).carrier C) (hCγ : C ⊆ γ)
    (h : ∀ ξ ∈ γ, ξ ∈ E → ∃ c ∈ C, ξ ⊆ c) : HasCountableBase (M.extend _ hG).carrier
      (tower (M.extend _ hG).carrier E (genericSet (P S hγ) G)) := by
  let N := (M.extend _ hG).carrier
  let g := genericSet (P S hγ) G
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hγN : γ ∈ N := hMN (csIter_mem_M S hγ)
  have hEN : E ∈ N := hMN hS.mem
  have hdir := directed_tower hS hsel hG
  have hg : g ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have hTN : tower N E g ∈ N := hdir.mem
  have hmem {T : ZFSet.{u}} : T ∈ tower N E g ↔ _ := mem_tower_iff hS hG hsel
  rcases (isCountableIn_iff_empty_or_surj hC).mp hCc with rfl | ⟨e, he, hef, hes⟩
  · refine base_of_min hTN hdir.top fun B hB ↦ ?_
    rcases hmem.mp hB with rfl | ⟨ξ, hξ, hξE, -⟩
    · exact .of_subset fun _ h ↦ h
    · obtain ⟨c, hc, -⟩ := h ξ hξ hξE
      exact (ZFSet.notMem_empty c hc).elim
  have hcs := definable_coordSet hg
  have heN : e ∈ N := he
  obtain ⟨s, hs, hsf, hss⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
    (B := tower N E g) (P := fun n T ↦ ∃ ξ ∈ γ, ξ ∈ E ∧ T = coordSet g ξ ∧
      ∃ c ∈ C, ZFSet.pair n c ∈ e ∧ c ∈ ξ) omega_mem hTN (by zfdef [hcs]) fun n hn ↦ by
        obtain ⟨c, hc, -⟩ := hef.2 n hn
        have hcC := (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
        obtain ⟨ξ, hξ, hξE, hcξ⟩ := hcof c (hCγ hcC)
        exact ⟨_, hmem.mpr (.inr ⟨ξ, hξ, hξE, rfl⟩), ξ, hξ, hξE, rfl, c, hcC, hc, hcξ⟩
  refine ⟨s, hs, hsf, fun B hB ↦ ?_⟩
  rcases hmem.mp hB with rfl | ⟨ξ, hξ, hξE, rfl⟩
  · exact ⟨0, .of_subset (hdir.inf _ (apply_mem_codomain hsf (zfNat_mem_omega 0))).1⟩
  obtain ⟨c, hc, hξc⟩ := h ξ hξ hξE
  obtain ⟨n, hn, hnc⟩ := hes c hc
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨ξ', hξ', hξE', he', c', -, hc', hcξ⟩ := hss _ hn
  obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hc' hnc
  refine ⟨n, ?_⟩
  rw [he']
  exact coordSet_almostSubset hS hsel hG hξ' hξE' hξ hξE (hξc.trans
    (((csIter_isOrdinal S hγ).mem hξ').isTransitive _ hcξ))

/-- If no countable set of stages is cofinal, the members of the tower decide all sequences. -/
private theorem decides_of_not_countable
    (hO : ∀ c ∈ γ, ∃ ξ ∈ γ, ξ ∈ O ∧ c ∈ ξ)
    (hsel : ∀ ξ (hξ : ξ ∈ κ), ξ ∈ E → ξ ∈ γ → SelectiveAt S E hξ) (hG : IsGeneric (P S hγ) G)
    (h : ¬ ∃ C ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier C ∧ C ⊆ γ ∧
      ∀ ξ ∈ γ, ξ ∈ E → ∃ c ∈ C, ξ ⊆ c) : Decides (M.extend _ hG).carrier
        (tower (M.extend _ hG).carrier E (genericSet (P S hγ) G)) := by
  intro f hf hff hd
  let N := (M.extend _ hG).carrier
  have hγo := csIter_isOrdinal S hγ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hfi := isFunction_of_isFunc hff
  have hfN : f ∈ N := hf
  have hrf := ran_mem hfN
  have hfp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hfo (n : ℕ) : apply f (zfNat n) ⊆ ZFSet.omega :=
    ((mem_powersetIn omega_mem).mp (apply_mem_codomain hff (zfNat_mem_omega n))).2
  let X := ZFSet.pairSep (fun n k ↦ ∃ A ∈ ran f, ZFSet.pair n A ∈ f ∧ k ∈ A) ZFSet.omega
    ZFSet.omega
  have hX : X ∈ N := pairSep_mem (by zfdef) omega_mem omega_mem
  have hXi {n : ℕ} {k : ZFSet.{u}} : ZFSet.pair (zfNat n) k ∈ X ↔ k ∈ apply f (zfNat n) := by
    constructor
    · intro hz
      obtain ⟨_, -, _, -, he, A, -, hA, hk⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact apply_eq_of_mem hfi hA ▸ hk
    · exact fun hk ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hfo n hk, rfl, _,
        mem_ran.mpr ⟨_, hfp n⟩, hfp n, hk⟩
  have hXs : X ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨C, hC, hCc, hCγ, hCX⟩ := exists_countable_support hS.proper hG
    (prod_mem hω hω) 
    (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega) hX hXs
  push Not at h
  obtain ⟨ξ₀, hξγ₀, -, hξC₀⟩ := h C (hMN hC) (by
    obtain ⟨j, hj, h⟩ := hCc
    exact ⟨j, hMN hj, h⟩) hCγ
  obtain ⟨ξ, hξγ, hξO, hξ₀⟩ := hO ξ₀ hξγ₀
  have hξE := hS.ordinary_subset hξO
  have hξC : ∀ c ∈ C, ¬ ξ ⊆ c := fun c hc h ↦
    hξC₀ c hc (((hγo.mem hξγ).isTransitive _ hξ₀).trans h)
  have hCξ : C ⊆ ξ := fun c hc ↦ by
    rcases (hγo.mem (hCγ hc)).mem_trichotomous (hγo.mem hξγ) with h | rfl | h
    · exact h
    · exact (hξC _ hc fun _ h ↦ h).elim
    · exact (hξC _ hc ((hγo.mem (hCγ hc)).isTransitive _ h)).elim
  have hξ := csIter_subset_kappa S hγ hξγ
  have hsub := hγo.isTransitive _ hξγ
  have hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ hsub hG
  let V := (M.extend _ hK).carrier
  have hVN : V ⊆ N := ProperPreservation.restrict_extension_subset hsub hG
  have hXV : X ∈ V := hCX ξ (ZFSet.mem_insert_of_mem κ hξ) hsub hCξ
  obtain ⟨H, hH, -, -, he⟩ := exists_coord_ordinary hS hG hξ hξO hξγ (hsel ξ hξ hξE hξγ)
  have hsl (n : ℕ) : apply f (zfNat n) ∈ powersetIn V ZFSet.omega := by
    refine (mem_powersetIn omega_mem).mpr ⟨?_, hfo n⟩
    have : apply f (zfNat n) = ZFSet.sep (fun k ↦ ZFSet.pair (zfNat n) k ∈ X) ZFSet.omega :=
      ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_sep.mpr ⟨hfo n hk, hXi.mpr hk⟩, fun hk ↦
        hXi.mp (ZFSet.mem_sep.mp hk).2⟩
    rw [this]
    have hnV : zfNat n ∈ V := trans omega_mem (zfNat_mem_omega n)
    exact sep_mem_of_definable (by zfdef) omega_mem
  have hfV : f ∈ V := by
    have hpV : powersetIn V ZFSet.omega ∈ V := powersetIn_mem omega_mem
    have : f = ZFSet.pairSep (fun n A ↦ (∀ k ∈ A, ZFSet.pair n k ∈ X) ∧
        ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ X → k ∈ A) ZFSet.omega (powersetIn V ZFSet.omega) := by
      ext z
      rw [ZFSet.mem_pairSep]
      constructor
      · intro hz
        obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain rfl := apply_eq_of_mem hfi hz
        exact ⟨_, hn, _, hsl n, rfl, fun k hk ↦ hXi.mpr hk, fun k _ hk ↦ hXi.mp hk⟩
      · rintro ⟨n, hn, A, hA, rfl, h1, h2⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hAo := ((mem_powersetIn omega_mem).mp hA).2
        obtain rfl : A = apply f (zfNat n) := ZFSet.ext fun k ↦ ⟨fun hk ↦ hXi.mp (h1 k hk),
          fun hk ↦ h2 k (hfo n hk) (hXi.mpr hk)⟩
        exact hfp n
    rw [this]
    exact pairSep_mem (by zfdef) omega_mem hpV
  refine ⟨_, (mem_tower_iff hS hG hsel).mpr (.inr ⟨ξ, hξγ, hξE, rfl⟩), ?_⟩
  rw [he]
  refine towerSet_decides hH hfV ⟨fun z hz ↦ ?_, hff.2⟩ hd
  obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain rfl := apply_eq_of_mem hfi hz
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hsl n⟩

/-- **Selectivity.** At all stages in `E` the coideal of the tower is selective. -/
theorem selectiveAt (hE : SpacedBy κ E O) : ∀ γ (hγ : γ ∈ κ), γ ∈ E → SelectiveAt S E hγ := by
  intro γ
  induction γ using ZFSet.inductionOn with
  | _ γ ih =>
    intro hγκ hγE G hG
    have hsel ξ (hξ : ξ ∈ κ) (hξE : ξ ∈ E) (hξγ : ξ ∈ γ) : SelectiveAt S E hξ := ih ξ hξγ hξ hξE
    have hdir := directed_tower hS hsel hG
    refine coideal_positive hdir ?_
    have hmem {T : ZFSet.{u}} := mem_tower_iff (T := T) hS hG hsel
    rcases hE γ hγκ hγE with h | ⟨ξ, hξ, hξE, h⟩ | h
    · refine .inl (base_of_min hdir.mem hdir.top fun B hB ↦ ?_)
      rcases hmem.mp hB with rfl | ⟨ξ, hξ, hξE, -⟩
      · exact .of_subset fun _ h ↦ h
      · exact (h ξ hξ hξE).elim
    · refine .inl (base_of_min hdir.mem (hmem.mpr (.inr ⟨ξ, hξ, hξE, rfl⟩)) fun B hB ↦ ?_)
      rcases hmem.mp hB with rfl | ⟨ξ', hξ', hξE', rfl⟩
      · exact .of_subset ZFSet.sep_subset
      · exact coordSet_almostSubset hS hsel hG hξ hξE hξ' hξE' (h ξ' hξ' hξE')
    · by_cases hc : ∃ C ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier C ∧
          C ⊆ γ ∧ ∀ ξ ∈ γ, ξ ∈ E → ∃ c ∈ C, ξ ⊆ c
      · obtain ⟨C, hC, hCc, hCγ, hcof⟩ := hc
        exact .inl (base_of_countable hS hsel hG (fun c hc ↦
          let ⟨ξ, hξ, hξO, h⟩ := h c hc; ⟨ξ, hξ, hS.ordinary_subset hξO, h⟩) hC hCc hCγ hcof)
      · exact .inr (decides_of_not_countable hS h hsel hG hc)

end TopologyByExample.Forcing.FilterLaver.Iteration
