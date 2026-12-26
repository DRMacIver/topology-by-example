/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.PartitionPromise.Iterand
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Small names for families of sets of nodes

Let `P` be a poset with the `ℵ₂`-chain condition and small conditions. Suppose that some condition
of `P` forces CH and that `σ` is a family of subsets of the binary tree. Then `σ` is equal below
this condition to a small name. We code the family by a subset of `ω₁ × (2^{<ω} ∪ {2^{<ω}})`, whose
rows are the members of the family, and use a nice name for the code.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel TreePoset PartitionForcing.Different
open PartitionForcing hiding Small

section Small

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B C P le : ZFSet.{u}}

/-- A set of small sets which injects into a small set is small. -/
theorem small_of_relation (hA : A ∈ V) (hAs : A ⊆ PartitionForcing.Small V)
    (hB : B ∈ PartitionForcing.Small V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) (h : ∀ z ∈ A, ∃ y ∈ B, R z y)
    (hi : ∀ z ∈ A, ∀ z' ∈ A, ∀ y, R z y → R z' y → z = z') : A ∈ PartitionForcing.Small V := by
  have hBV := trans small_mem hB
  have h1 := aleph1In_mem (M := V)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hA hBV hR h
  have hn := isFunction_of_isFunc hFf
  have hAB : HasInjectionIn V A B := ⟨F, hF, hFf, fun z hz z' hz' y _ hy hy' ↦
    hi z hz z' hz' y (apply_eq_of_mem hn hy ▸ hFs z hz) (apply_eq_of_mem hn hy' ▸ hFs z' hz')⟩
  obtain ⟨e, he, hei⟩ := small_size hB
  exact small_of_subset hA hAs (hasInjectionIn_trans hA hBV h1 hAB
    (hasInjectionIn_trans hBV (tc_mem hBV) h1 (hasInjectionIn_of_subset hBV (subset_tc B))
      ⟨e, he, hei⟩))

/-- The unordered pair of two small sets is small. -/
theorem small_upair {a b : ZFSet.{u}} (ha : a ∈ PartitionForcing.Small V)
    (hb : b ∈ PartitionForcing.Small V) :
    ({a, b} : ZFSet.{u}) ∈ PartitionForcing.Small V :=
  small_trans (small_pair ha hb) (ZFSet.mem_pair.mpr (.inr rfl))

/-- The name for a pair is small if both names are. -/
theorem small_opairName {a b : ZFSet.{u}} (ha : a ∈ PartitionForcing.Small V)
    (hb : b ∈ PartitionForcing.Small V) :
    opairName ∅ a b ∈ PartitionForcing.Small V := by
  have key {a b : ZFSet.{u}} (ha : a ∈ PartitionForcing.Small V)
      (hb : b ∈ PartitionForcing.Small V) : upairName ∅ a b ∈ PartitionForcing.Small V :=
    small_upair (small_pair ha small_empty) (small_pair hb small_empty)
  exact key (key ha ha) (key ha hb)

/-- A nice name over a small poset with the `ℵ₂`-chain condition is small if there are at most `ℵ₁`
possible elements. -/
theorem niceN_small_aleph1 {P : ForcingPoset V} (hcc : HasAleph2CC V P)
    (hs : P.P ⊆ PartitionForcing.Small V) (hC : C ∈ V) (hCs : C ⊆ PartitionForcing.Small V)
    (hC1 : HasInjectionIn V C (aleph1In V)) :
    niceN V C P.P P.le ⊆ PartitionForcing.Small V := by
  intro τ hτ
  have hP := P.P_mem
  obtain ⟨hτ, hanti⟩ := ZFSet.mem_sep.mp hτ
  obtain ⟨hτV, hτs⟩ := (mem_powN hP hC).mp hτ
  have h1 := aleph1In_mem (M := V)
  have hpow := powersetIn_mem hP
  have hsub : ZFSet.omega ⊆ aleph1In V := omega_subset_alephNatIn 1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun c A ↦ ∀ q ∈ P.P, q ∈ A ↔ ZFSet.pair c q ∈ τ) hC hpow (by zfdef) (fun c hc ↦ by
      have hcV := trans hC hc
      exact ⟨ZFSet.sep (fun q ↦ ZFSet.pair c q ∈ τ) P.P, (mem_powersetIn hP).mpr
        ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩,
        fun q hq ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩⟩)
  have hU := sUnion_mem (ran_mem hF)
  have hU1 : HasInjectionIn V (ZFSet.sUnion (ran F)) (aleph1In V) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hsub hC hC1 hF
      (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun c hc ↦ by
        obtain ⟨hA, hAP⟩ := (mem_powersetIn hP).mp (apply_mem_codomain hFf hc)
        refine hcc _ hA ⟨hAP, fun p hp q hq hne ↦ ?_⟩
        exact hanti c hc p (hAP hp) q (hAP hq) ((hFs c hc p (hAP hp)).mp hp)
          ((hFs c hc q (hAP hq)).mp hq) hne
  have hprod := prod_mem hC hU
  refine small_of_subset hτV (fun z hz ↦ ?_) (hasInjectionIn_trans hτV hprod h1
    (hasInjectionIn_of_subset hτV fun z hz ↦ ?_) (hasInjectionIn_trans hprod (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hC hU h1 h1 hC1 hU1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)))
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    exact small_pair (hCs hc) (hs hq)
  · obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    refine ZFSet.pair_mem_prod.mpr ⟨hc, ZFSet.mem_sUnion.mpr ⟨apply F c, mem_ran.mpr ⟨c,
      pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hc)⟩, ?_⟩⟩
    exact (hFs c hc q hq).mpr hz

/-- The function which maps `x` to its canonical name is definable. -/
theorem definable_check : Definable2 V fun y x ↦ y = check ∅ x :=
  ((definable2_check (M := V) (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
    fun _ _ ↦ Iff.rfl

/-- Canonical names of different sets are different. -/
theorem check_inj {x y : ZFSet.{u}} (h : check ∅ x = check ∅ y) : x = y := by
  have h := congrArg (val {(∅ : ZFSet.{u})}) h
  rwa [val_check rfl, val_check rfl] at h

/-- The canonical names of the elements of a small set `X` form a small set. -/
theorem small_checkN {X : ZFSet.{u}} (hX : X ∈ PartitionForcing.Small V) :
    checkN X ∈ PartitionForcing.Small V := by
  have hd := definable_check (V := V)
  have hXV := trans small_mem hX
  refine small_of_relation (checkN_mem hXV) (fun z hz ↦ ?_) hX (R := fun z y ↦ z = check ∅ y)
    (by zfdef [hd]) (fun z hz ↦ mem_checkN.mp hz) fun z _ z' _ y h h' ↦ h.trans h'.symm
  obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hz
  exact small_check (small_trans hX hx)

/-- A small set has at most `ℵ₁` elements. -/
theorem small_hasInjectionIn {X : ZFSet.{u}} (hX : X ∈ PartitionForcing.Small V) :
    HasInjectionIn V X (aleph1In V) := by
  have hXV := trans small_mem hX
  obtain ⟨e, he, hei⟩ := small_size hX
  exact hasInjectionIn_trans hXV (tc_mem hXV) aleph1In_mem
    (hasInjectionIn_of_subset hXV (subset_tc X)) ⟨e, he, hei⟩

/-- The set `ω₁` is small. -/
theorem small_aleph1 : aleph1In V ∈ PartitionForcing.Small V :=
  ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In

/-- The binary tree is small. -/
theorem small_nodes : rndBinSeqs.{u} ∈ PartitionForcing.Small V :=
  finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2
    (small_trans omega_small (zfNat_mem_omega 2))

end Small

/-! ### Codes -/

/-- The set `s` is the row of `c` with index `i`. -/
@[expose] def CodeRow (c i s : ZFSet.{u}) : Prop :=
  ∀ t ∈ rndBinSeqs.{u}, t ∈ s ↔ ZFSet.pair i t ∈ c

/-- The set of all possible elements of a code. -/
@[expose] noncomputable def codeBase (w : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod w (insert rndBinSeqs.{u} rndBinSeqs.{u})

/-- The set `c` codes the family `F`: its members are the rows of `c` with a marked index. -/
@[expose] def Codes (w c F : ZFSet.{u}) : Prop :=
  (∀ a ∈ F, ∃ i ∈ w, ZFSet.pair i rndBinSeqs.{u} ∈ c ∧ CodeRow c i a) ∧
    ∀ i ∈ w, ZFSet.pair i rndBinSeqs.{u} ∈ c → ∃ a ∈ F, CodeRow c i a

/-- Under CH every family of sets of nodes has a code. -/
theorem exists_codes {W : Set ZFSet.{u}} [TransitiveModel W] (hCH : CHIn W) {F : ZFSet.{u}}
    (hF : F ∈ families W) : ∃ c ∈ W, c ⊆ codeBase (aleph1In W) ∧ Codes (aleph1In W) c F := by
  have hB := rndBinSeqs_mem (M := W)
  have hw := aleph1In_mem (M := W)
  obtain ⟨hFW, hFs⟩ := mem_families.mp hF
  have hFs {a} (ha : a ∈ F) : a ⊆ rndBinSeqs.{u} := (mem_nodeSets.mp (hFs ha)).2
  obtain ⟨g, hg, hgf, hgi⟩ : HasInjectionIn W F (aleph1In W) :=
    hasInjectionIn_trans hFW (powersetIn_mem omega_mem) hw
      (hasInjectionIn_trans hFW nodeSets_mem (powersetIn_mem omega_mem)
        (hasInjectionIn_of_subset hFW (mem_families.mp hF).2)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)) hCH
  let c := ZFSet.pairSep (fun i t ↦ ∃ a ∈ F, ZFSet.pair a i ∈ g ∧ (t ∈ a ∨ t = rndBinSeqs.{u}))
    (aleph1In W) (insert rndBinSeqs.{u} rndBinSeqs.{u})
  have hc {i t} : ZFSet.pair i t ∈ c ↔ i ∈ aleph1In W ∧ t ∈ insert rndBinSeqs.{u} rndBinSeqs.{u} ∧
      ∃ a ∈ F, ZFSet.pair a i ∈ g ∧ (t ∈ a ∨ t = rndBinSeqs.{u}) := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hr {a i} (ha : a ∈ F) (h : ZFSet.pair a i ∈ g) : CodeRow c i a := by
    have hi := (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
    refine fun t ht ↦ ⟨fun hta ↦ hc.mpr ⟨hi, ZFSet.mem_insert_of_mem _ ht, a, ha, h, .inl hta⟩,
      fun h' ↦ ?_⟩
    obtain ⟨-, -, b, hb, hbi, htb | rfl⟩ := hc.mp h'
    · exact hgi b hb a ha i hi hbi h ▸ htb
    · exact (ZFSet.mem_irrefl _ ht).elim
  refine ⟨c, pairSep_mem (by zfdef) hw (insert_mem hB hB), fun z hz ↦ ?_, fun a ha ↦ ?_,
    fun i _ hi ↦ ?_⟩
  · obtain ⟨i, hi, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩
  · obtain ⟨i, h, -⟩ := hgf.2 a ha
    have hi := (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
    exact ⟨i, hi, hc.mpr ⟨hi, ZFSet.mem_insert _ _, a, ha, h, .inr rfl⟩, hr ha h⟩
  · obtain ⟨-, -, a, ha, h, -⟩ := hc.mp hi
    exact ⟨a, ha, hr ha h⟩

/-! ### Names for codes -/

section Names

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include ho

/-- **Mixing.** If below `q` some subset of `X` has a bounded property, then it has a nice name. -/
theorem exists_nice_mixture {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) {X : ZFSet.{u}}
    (hX : X ∈ M.carrier) {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M.carrier)
    (hνn : ∀ i, IsName P.P (ν i)) {q : ZFSet.{u}} (hq : q ∈ P.P)
    (h : ∀ G (hG : IsGeneric P G), q ∈ G → ∃ c ∈ (M.extend P hG).carrier, c ⊆ X ∧
      R (envCons c (val G ∘ ν))) :
    ∃ κ ∈ niceN M.carrier (checkN X) P.P P.le, ∀ G, IsGeneric P G → q ∈ G →
      R (envCons (val G κ) (val G ∘ ν)) := by
  obtain ⟨φ, -, hφ⟩ := hR
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hC := checkN_mem hX
  have hBM := niceN_mem hC P.P_mem P.le_mem
  have hBn : ∀ σ ∈ niceN M.carrier (checkN X) P.P P.le, IsName P.P σ := fun σ hσ ↦
    isName_powN P.P_mem hC (fun _ ↦ isName_checkN h0P) (ZFSet.mem_sep.mp hσ).1
  have key {σ G} (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hG : IsGeneric P G) :
      R (envCons (val G σ) (val G ∘ ν)) ↔ ∃ r ∈ G, Forces P φ r (envCons σ ν) := by
    have h₁ (i) : envCons σ ν i ∈ M.carrier := by
      cases i <;> [exact hσ; exact hν _]
    have h₂ (i) : IsName P.P (envCons σ ν i) := by
      cases i <;> [exact hσn; exact hνn _]
    rw [← truth_lemma hG φ h₁ h₂, hφ (genericExtension M.carrier P.P G)
      (M.extend P hG).model.trans (val G ∘ _) (fun i ↦ ⟨_, h₁ i, h₂ i, rfl⟩)]
    refine iff_of_eq (congrArg R ?_)
    funext i
    cases i <;> rfl
  obtain ⟨A, μ, hA, hAa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq hBM hBn (definable_forces_cons M P φ hν) fun r hr hrq ↦ by
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
      obtain ⟨c, ⟨σ, hσ, hσn, hσc⟩, hcX, hcR⟩ := h G hG (hG.upward hrG hq hrq)
      obtain ⟨τ, hτ, hv⟩ := exists_niceN M P ho hX hσ hσn
      have hτM := trans hBM hτ
      have he : val G τ = c := (hv G hG (hσc ▸ hcX)).trans hσc
      obtain ⟨b, hb, hbf⟩ := (key hτM (hBn τ hτ) hG).mp (he ▸ hcR)
      obtain ⟨v, hv, hvr, hvb⟩ := hG.directed hrG hb
      exact ⟨v, hG.subset hv, hvr, τ, hτ, hbf.mono hvb⟩
  obtain ⟨κ, hκ, hv⟩ := exists_niceN M P ho hX hμ hμn
  refine ⟨κ, hκ, fun G hG hqG ↦ ?_⟩
  obtain ⟨a, haG, haA⟩ := LaverHitting.generic_meets hG hqG hA hAa.1 hpred
  obtain ⟨-, σ, hσ, hf, he⟩ := hspec a haA
  have hσM := trans hBM hσ
  have hμσ := (truth_eq hG hμ hσM hμn (hBn σ hσ)).mpr ⟨a, haG, he⟩
  have hsub : val G μ ⊆ X := by
    rw [hμσ]
    intro y hy
    obtain ⟨c, p, hz, -, rfl⟩ := mem_val.mp hy
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp (ZFSet.pair_mem_prod.mp
      (((mem_powN P.P_mem hC).mp (ZFSet.mem_sep.mp hσ).1).2 hz)).1
    rw [val_check (ho ▸ hG.one_mem)]
    exact hx
  rw [hv G hG hsub, hμσ]
  exact (key hσM (hBn σ hσ) hG).mpr ⟨a, haG, hf⟩

/-- **A small name for the coded family.** A small name for a subset of `codeBase w` gives a small
name for the family which it codes. -/
theorem exists_small_family (hs : P.P ⊆ PartitionForcing.Small M.carrier) {w κ : ZFSet.{u}}
    (hw : w ∈ M.carrier) (hκ : κ ∈ PartitionForcing.Small M.carrier)
    (hκn : κ ∈ powN M.carrier P.P (checkN (codeBase w))) :
    ∃ ρ ∈ PartitionForcing.Small M.carrier, IsName P.P ρ ∧ ∀ G, IsGeneric P G →
      ∀ F, (∀ a ∈ F, a ⊆ rndBinSeqs.{u}) → Codes w (val G κ) F → val G ρ = F := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hP := P.P_mem
  have hck := definable_check (V := M.carrier)
  have hD : codeBase w ∈ M.carrier := prod_mem hw (insert_mem hB hB)
  have hCD := checkN_mem hD
  have hCB := checkN_mem hB
  have hκM := trans small_mem hκ
  have hκs := ((mem_powN hP hCD).mp hκn).2
  have hDt {i t : ZFSet.{u}} (hi : i ∈ w) (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair i t ∈ codeBase w :=
    ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_insert_of_mem _ ht⟩
  have hDm {i : ZFSet.{u}} (hi : i ∈ w) : ZFSet.pair i rndBinSeqs.{u} ∈ codeBase w :=
    ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_insert _ _⟩
  -- The pair `y` in the name `κ` belongs to the element `(i, t)` and to the condition `p`.
  let K (y i t p : ZFSet.{u}) := ∃ d ∈ codeBase w, d = ZFSet.pair i t ∧ ∃ e ∈ checkN (codeBase w),
    e = check ∅ d ∧ y = ZFSet.pair e p
  have hK {y i t p} (hd : ZFSet.pair i t ∈ codeBase w) :
      K y i t p ↔ y = ZFSet.pair (check ∅ (ZFSet.pair i t)) p := by
    constructor
    · rintro ⟨_, -, rfl, _, -, rfl, rfl⟩
      rfl
    · exact fun h ↦ ⟨_, hd, rfl, _, mem_checkN.mpr ⟨_, hd, rfl⟩, rfl, h⟩
  have hval {G} (hG : IsGeneric P G) {d} (hd : d ∈ codeBase w) :
      d ∈ val G κ ↔ ∃ p ∈ G, ZFSet.pair (check ∅ d) p ∈ κ := by
    have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [mem_val]
    constructor
    · rintro ⟨c, p, hz, hp, he⟩
      obtain ⟨x, -, rfl⟩ := mem_checkN.mp (ZFSet.pair_mem_prod.mp (hκs hz)).1
      rw [val_check h0] at he
      exact ⟨p, hp, he ▸ hz⟩
    · exact fun ⟨p, hp, hz⟩ ↦ ⟨_, p, hz, hp, val_check h0 d⟩
  -- Names for the rows.
  let Row (i s : ZFSet.{u}) := ∀ e ∈ checkN rndBinSeqs.{u}, ∀ p ∈ P.P, ZFSet.pair e p ∈ s ↔
    ∃ t ∈ rndBinSeqs.{u}, e = check ∅ t ∧ ∃ y ∈ κ, K y i t p
  have hRow : Definable2 M.carrier Row := by zfdef [hck]
  have hN := treeN_mem hP
  have hNn {s} (h : s ∈ treeN M.carrier P.P) := (mem_powN hP hCB).mp h
  have hrow {i s t p} (hi : i ∈ w) (h : Row i s) (ht : t ∈ rndBinSeqs.{u}) (hp : p ∈ P.P) :
      ZFSet.pair (check ∅ t) p ∈ s ↔ ZFSet.pair (check ∅ (ZFSet.pair i t)) p ∈ κ := by
    refine (h _ (mem_checkN.mpr ⟨t, ht, rfl⟩) p hp).trans ⟨?_, fun h ↦ ⟨t, ht, rfl, _, h,
      (hK (hDt hi ht)).mpr rfl⟩⟩
    rintro ⟨t', ht', he, y, hy, hKy⟩
    obtain rfl := check_inj he
    exact (hK (hDt hi ht)).mp hKy ▸ hy
  have hex {i} (hi : i ∈ w) : ∃ s ∈ treeN M.carrier P.P, Row i s := by
    have hiM := trans hw hi
    refine ⟨ZFSet.pairSep (fun e p ↦ ∃ t ∈ rndBinSeqs.{u}, e = check ∅ t ∧ ∃ y ∈ κ, K y i t p)
      (checkN rndBinSeqs.{u}) P.P, (mem_powN hP hCB).mpr ⟨pairSep_mem (by zfdef [hck]) hCB hP,
        fun z hz ↦ ?_⟩, fun e he p hp ↦ ?_⟩
    · obtain ⟨e, he, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨he, hp⟩
    · exact pair_mem_sep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨he, hp, h⟩⟩
  have huniq {i s s'} (hs : s ∈ treeN M.carrier P.P) (hs' : s' ∈ treeN M.carrier P.P)
      (h : Row i s) (h' : Row i s') : s = s' := by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp ((hNn hs).2 hz)
      exact (h' e he p hp).mpr ((h e he p hp).mp hz)
    · obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp ((hNn hs').2 hz)
      exact (h e he p hp).mpr ((h' e he p hp).mp hz)
  have hrows {i s} (hi : i ∈ w) (hsN : s ∈ treeN M.carrier P.P) (h : Row i s) :
      s ∈ PartitionForcing.Small M.carrier := by
    have hiM := trans hw hi
    refine small_of_relation (hNn hsN).1 (fun z hz ↦ ?_) hκ
      (R := fun z y ↦ ∃ t ∈ rndBinSeqs.{u}, ∃ p ∈ P.P, ∃ e ∈ checkN rndBinSeqs.{u},
        e = check ∅ t ∧ z = ZFSet.pair e p ∧ K y i t p) (by zfdef [hck]) (fun z hz ↦ ?_) ?_
    · obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp ((hNn hsN).2 hz)
      exact small_pair (small_trans (small_checkN small_nodes) he) (hs hp)
    · obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp ((hNn hsN).2 hz)
      obtain ⟨t, ht, het, y, hy, hKy⟩ := (h e he p hp).mp hz
      exact ⟨y, hy, t, ht, p, hp, e, he, het, rfl, hKy⟩
    · rintro z - z' - y ⟨t, ht, p, -, _, -, rfl, rfl, h⟩ ⟨t', ht', p', -, _, -, rfl, rfl, h'⟩
      obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp
        (((hK (hDt hi ht)).mp h).symm.trans ((hK (hDt hi ht')).mp h'))
      rw [(ZFSet.pair_inj.mp (check_inj he)).2]
  -- The name for the family.
  let S (s p y : ZFSet.{u}) := ∃ i ∈ w, Row i s ∧ K y i rndBinSeqs.{u} p
  let ρ := ZFSet.pairSep (fun s p ↦ ∃ y ∈ κ, S s p y) (treeN M.carrier P.P) P.P
  have hρ : ρ ∈ M.carrier := pairSep_mem (by zfdef [hck, hRow]) hN hP
  have hρi {s p} : ZFSet.pair s p ∈ ρ ↔ s ∈ treeN M.carrier P.P ∧ p ∈ P.P ∧
      ∃ i ∈ w, Row i s ∧ ZFSet.pair (check ∅ (ZFSet.pair i rndBinSeqs.{u})) p ∈ κ := by
    refine pair_mem_sep.trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨y, hy, i, hi, h, hKy⟩
      exact ⟨i, hi, h, (hK (hDm hi)).mp hKy ▸ hy⟩
    · rintro ⟨i, hi, h, hy⟩
      exact ⟨_, hy, i, hi, h, (hK (hDm hi)).mpr rfl⟩
  refine ⟨ρ, small_of_relation hρ (fun z hz ↦ ?_) hκ
    (R := fun z y ↦ ∃ s ∈ treeN M.carrier P.P, ∃ p ∈ P.P, z = ZFSet.pair s p ∧ S s p y)
    (by zfdef [hck, hRow]) (fun z hz ↦ ?_) ?_, isName_iff.mpr fun z hz ↦ ?_,
    fun G hG F hF hc ↦ ?_⟩
  · obtain ⟨s, hsN, p, hp, rfl, y, -, i, hi, h, -⟩ := ZFSet.mem_pairSep.mp hz
    exact small_pair (hrows hi hsN h) (hs hp)
  · obtain ⟨s, hsN, p, hp, rfl, y, hy, h⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨y, hy, s, hsN, p, hp, rfl, h⟩
  · rintro z - z' - y ⟨s, hsN, p, -, rfl, i, hi, h, hy⟩ ⟨s', hsN', p', -, rfl, i', hi', h', hy'⟩
    obtain ⟨he, rfl⟩ := ZFSet.pair_inj.mp
      (((hK (hDm hi)).mp hy).symm.trans ((hK (hDm hi')).mp hy'))
    obtain rfl := (ZFSet.pair_inj.mp (check_inj he)).1
    rw [huniq hsN hsN' h h']
  · obtain ⟨s, hsN, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨s, p, rfl, hp, isName_treeN hP h0P hsN⟩
  · have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    have hvs {i s} (hi : i ∈ w) (hsN : s ∈ treeN M.carrier P.P) (h : Row i s) :
        val G s ⊆ rndBinSeqs.{u} ∧ CodeRow (val G κ) i (val G s) := by
      have hv {x} : x ∈ val G s ↔ x ∈ rndBinSeqs.{u} ∧ ZFSet.pair i x ∈ val G κ := by
        rw [mem_val]
        constructor
        · rintro ⟨e, p, hz, hp, rfl⟩
          obtain ⟨t, ht, rfl⟩ := mem_checkN.mp (ZFSet.pair_mem_prod.mp ((hNn hsN).2 hz)).1
          rw [val_check h0]
          exact ⟨ht, (hval hG (hDt hi ht)).mpr ⟨p, hp, (hrow hi h ht (hG.subset hp)).mp hz⟩⟩
        · rintro ⟨hx, h'⟩
          obtain ⟨p, hp, hz⟩ := (hval hG (hDt hi hx)).mp h'
          exact ⟨_, p, (hrow hi h hx (hG.subset hp)).mpr hz, hp, val_check h0 x⟩
      exact ⟨fun x hx ↦ (hv.mp hx).1, fun t ht ↦ hv.trans (and_iff_right ht)⟩
    have hunq {i a b} (ha : a ⊆ rndBinSeqs.{u}) (hb : b ⊆ rndBinSeqs.{u})
        (h : CodeRow (val G κ) i a) (h' : CodeRow (val G κ) i b) : a = b :=
      ZFSet.ext fun t ↦ ⟨fun ht ↦ (h' t (ha ht)).mpr ((h t (ha ht)).mp ht),
        fun ht ↦ (h t (hb ht)).mpr ((h' t (hb ht)).mp ht)⟩
    refine ZFSet.ext fun a ↦ ?_
    rw [mem_val]
    constructor
    · rintro ⟨s, p, hz, hp, rfl⟩
      obtain ⟨hsN, -, i, hi, h, hz⟩ := hρi.mp hz
      obtain ⟨b, hb, hbi⟩ := hc.2 i hi ((hval hG (hDm hi)).mpr ⟨p, hp, hz⟩)
      obtain ⟨hsub, hr⟩ := hvs hi hsN h
      exact hunq (hF b hb) hsub hbi hr ▸ hb
    · intro ha
      obtain ⟨i, hi, hm, har⟩ := hc.1 a ha
      obtain ⟨p, hp, hz⟩ := (hval hG (hDm hi)).mp hm
      obtain ⟨s, hsN, h⟩ := hex hi
      obtain ⟨hsub, hr⟩ := hvs hi hsN h
      exact ⟨s, p, hρi.mpr ⟨hsN, hG.subset hp, i, hi, h, hz⟩, hp, hunq hsub (hF a ha) hr har⟩

/-- **Small names for conditions.** Let `P` have the `ℵ₂`-chain condition and small conditions, let
it preserve `ω₁`, and let it force CH. If `q` forces that `σ` is a condition of the forcing with
promises, then `σ` is equal below `q` to a small name. -/
theorem exists_small_condition (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    (h1 : ∀ K (hK : IsGeneric P K), aleph1In (M.extend P hK).carrier = aleph1In M.carrier)
    (hCH : ∀ K (hK : IsGeneric P K), CHIn (M.extend P hK).carrier) {σ q : ZFSet.{u}}
    (hσ : σ ∈ condN M.carrier P.P) (hq : q ∈ P.P)
    (h : ∀ G (hG : IsGeneric P G), q ∈ G →
      val G σ ∈ (promisePoset (M.extend P hG).carrier).P) :
    ∃ τ ∈ PartitionForcing.Small M.carrier, IsName P.P τ ∧ ∀ G, IsGeneric P G → q ∈ G →
      val G τ = val G σ := by
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hP := P.P_mem
  have hw := aleph1In_mem (M := M.carrier)
  have hD : codeBase (aleph1In M.carrier) ∈ M.carrier := prod_mem hw (insert_mem hB hB)
  obtain ⟨σ₁, hσ₁, σ₂, hσ₂, rfl⟩ := mem_pairN.mp hσ
  have hσ₁M := trans (treeN_mem hP) hσ₁
  have hσ₁n := isName_treeN hP h0P hσ₁
  have hσ₂M := trans (powN_mem hP (treeN_mem hP)) hσ₂
  have hσ₂n := isName_powN hP (treeN_mem hP) (fun _ ↦ isName_treeN hP h0P) hσ₂
  have hm {G} (hG : IsGeneric P G) (hqG : q ∈ G) := mem_iff.mp
    (val_opairName (σ := σ₁) (τ := σ₂) (ho ▸ hG.one_mem) ▸ h G hG hqG)
  have hv {G} (hG : IsGeneric P G) (x : ZFSet.{u}) : val G (check ∅ x) = x :=
    val_check (ho ▸ hG.one_mem) x
  -- The tree.
  obtain ⟨τ₁, hτ₁, hv₁⟩ := exists_niceN M P ho hB hσ₁M hσ₁n
  have hτ₁s := niceN_small_aleph1 hcc hs (checkN_mem hB)
    (fun _ ↦ small_trans (small_checkN small_nodes))
      (small_hasInjectionIn (small_checkN small_nodes)) hτ₁
  -- The code of the family.
  let ν : ℕ → ZFSet.{u}
    | 0 => σ₂
    | 1 => check ∅ (aleph1In M.carrier)
    | _ => check ∅ rndBinSeqs.{u}
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ a ∈ ρ 1, ∃ i ∈ ρ 2, ZFSet.pair i (ρ 3) ∈ ρ 0 ∧
        ∀ t ∈ ρ 3, t ∈ a ↔ ZFSet.pair i t ∈ ρ 0) ∧
      ∀ i ∈ ρ 2, ZFSet.pair i (ρ 3) ∈ ρ 0 → ∃ a ∈ ρ 1, ∀ t ∈ ρ 3, t ∈ a ↔ ZFSet.pair i t ∈ ρ 0 :=
    (PureDelta0.ball 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 5 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 1 0 3)))))).and
      (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 4 1).imp (PureDelta0.bex 2
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 2 0 3))))))
  have hν {G} (hG : IsGeneric P G) (c : ZFSet.{u}) : ((∀ a ∈ envCons c (val G ∘ ν) 1,
      ∃ i ∈ envCons c (val G ∘ ν) 2, ZFSet.pair i (envCons c (val G ∘ ν) 3) ∈ c ∧
        ∀ t ∈ envCons c (val G ∘ ν) 3, t ∈ a ↔ ZFSet.pair i t ∈ c) ∧
      ∀ i ∈ envCons c (val G ∘ ν) 2, ZFSet.pair i (envCons c (val G ∘ ν) 3) ∈ c →
        ∃ a ∈ envCons c (val G ∘ ν) 1, ∀ t ∈ envCons c (val G ∘ ν) 3,
          t ∈ a ↔ ZFSet.pair i t ∈ c) ↔ Codes (aleph1In M.carrier) c (val G σ₂) := by
    change (∀ a ∈ val G σ₂, ∃ i ∈ val G (check ∅ (aleph1In M.carrier)),
      ZFSet.pair i (val G (check ∅ rndBinSeqs.{u})) ∈ c ∧
        ∀ t ∈ val G (check ∅ rndBinSeqs.{u}), t ∈ a ↔ ZFSet.pair i t ∈ c) ∧
      (∀ i ∈ val G (check ∅ (aleph1In M.carrier)),
        ZFSet.pair i (val G (check ∅ rndBinSeqs.{u})) ∈ c → ∃ a ∈ val G σ₂,
          ∀ t ∈ val G (check ∅ rndBinSeqs.{u}), t ∈ a ↔ ZFSet.pair i t ∈ c) ↔ _
    rw [hv hG, hv hG]
    exact Iff.rfl
  obtain ⟨κ, hκ, hκv⟩ := exists_nice_mixture M P ho hR hD (ν := ν)
    (fun i ↦ by rcases i with _ | _ | _ <;> [exact hσ₂M; exact check_mem (empty_mem _) hw;
      exact check_mem (empty_mem _) hB])
    (fun i ↦ by rcases i with _ | _ | _ <;> [exact hσ₂n; exact isName_check h0P _;
      exact isName_check h0P _]) hq fun G hG hqG ↦ by
        obtain ⟨c, hc, hcs, hcF⟩ := exists_codes (hCH G hG) (hm hG hqG).1.mem_families
        rw [h1 G hG] at hcs hcF
        exact ⟨c, hc, hcs, (hν hG c).mpr hcF⟩
  have hDs : codeBase (aleph1In M.carrier) ∈ PartitionForcing.Small M.carrier := by
    have h11 := prod_mem hw hw
    have hI : insert rndBinSeqs.{u} rndBinSeqs.{u} ∈ M.carrier := insert_mem hB hB
    have hIs : insert rndBinSeqs.{u} rndBinSeqs.{u} ⊆ PartitionForcing.Small M.carrier :=
      fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        exacts [small_nodes, small_trans small_nodes hx]
    have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
    have hI1 : HasInjectionIn M.carrier (insert rndBinSeqs.{u} rndBinSeqs.{u})
        (aleph1In M.carrier) :=
      hasInjectionIn_trans hI omega_mem hw
        (isCountableIn_insert hB hB isCountableIn_rndBinSeqs)
        (hasInjectionIn_of_subset omega_mem hsub)
    refine small_of_subset hD (fun z hz ↦ ?_) (hasInjectionIn_trans hD h11 hw
      (hasInjectionIn_prod_map hw hI hw hw (hasInjectionIn_of_subset hw fun _ h ↦ h) hI1)
      (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In hsub))
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (small_trans small_aleph1 hi) (hIs ht)
  have hκs := niceN_small_aleph1 hcc hs (checkN_mem hD)
    (fun _ ↦ small_trans (small_checkN hDs)) (small_hasInjectionIn (small_checkN hDs)) hκ
  obtain ⟨τ₂, hτ₂, hτ₂n, hv₂⟩ := exists_small_family M P ho hs hw hκs (ZFSet.mem_sep.mp hκ).1
  refine ⟨_, small_opairName hτ₁s hτ₂, isName_opairName h0P
    (isName_powN hP (checkN_mem hB) (fun _ ↦ isName_checkN h0P) (ZFSet.mem_sep.mp hτ₁).1) hτ₂n,
      fun G hG hqG ↦ ?_⟩
  obtain ⟨hr, ht⟩ := hm hG hqG
  rw [val_opairName (ho ▸ hG.one_mem), val_opairName (ho ▸ hG.one_mem),
    hv₁ G hG ht.1.2.1, hv₂ G hG _ hr.sub ((hν hG _).mp (hκv G hG hqG))]

end Names

end TopologyByExample.Forcing.PartitionPromise
