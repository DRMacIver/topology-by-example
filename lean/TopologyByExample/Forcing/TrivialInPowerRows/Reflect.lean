/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReachingStages
public import TopologyByExample.Forcing.TrivialInPowerRows.Reads
import TopologyByExample.Forcing.Square.Density
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# Reflecting forced statements about sets of natural numbers

Consider a countable support iteration of proper posets of length `ω₂` with the `ℵ₂` chain condition
and CH at each proper initial stage. Let `F` name a set in the last model `M[G]`. Suppose that
finitely many first-order relations `T i a b F` are given such that for each set `a` of natural
numbers in `M[G]` there is a set `b` of natural numbers with `T i a b F`. Then there are arbitrarily
large stages `α < ω₂` of uncountable cofinality such that for each `a` in the model of the stage `α`
there is such a `b` in this model, and moreover `T i a b F` holds in *all* generic extensions by the
iteration whose generic filter agrees with `G` below `α`. The pairs `(a, b)` can be chosen from a
relation in the model of the stage `α`, and the stage `α` in any given reaching set.

The stage `α` is found in `M[G]`, where `ω₂` is still regular. It is closed under a test which
bounds the domains of the conditions in `G` which force `T i a b F`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel Unpredictable PPointLimit MillerReflect TrivialAutomorphisms PartitionForcing
  TrivialGluing

/-! ### Closure tests -/

/-- Finitely many closure tests can be combined. -/
theorem closureTest_forall {V : Set ZFSet.{u}} [TransitiveModel V] {ι : Type*} [Finite ι]
    {R : ι → ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ i, ClosureTest V (R i)) :
    ClosureTest V fun x y ↦ ∀ i, R i x y := by
  induction ι using Finite.induction_empty_option with
  | of_equiv e ih =>
    have := ih fun i ↦ h (e i)
    simpa only [e.forall_congr_left, Equiv.apply_symm_apply] using this
  | h_empty =>
    have h0 := ClosureTest.of_bound (M := V) (R := fun i j ↦ i = j) (by zfdef)
      fun i hi ↦ ⟨i, hi, rfl⟩
    refine ⟨(DefinablePred.prop' True).of_iff fun _ _ ↦ by simp, fun x hx ↦ ?_,
      fun _ _ _ _ _ _ _ _ i ↦ i.elim⟩
    obtain ⟨y, hy, hxy, -⟩ := h0.cofinal x hx
    exact ⟨y, hy, hxy, fun i ↦ i.elim⟩
  | h_option ih =>
    have := (h none).and (ih fun i ↦ h (some i))
    simpa only [Option.forall] using this

/-- The set `a` has the code `σ` with respect to `g`. -/
@[expose] def Coded (g σ a : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, n ∈ a ↔ ∃ p ∈ g, ZFSet.pair n p ∈ σ

theorem coded_iff {g σ a : ZFSet.{u}} (ha : a ⊆ ZFSet.omega) : Coded g σ a ↔ a = read g σ := by
  constructor
  · exact fun h ↦ ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_read.mpr ⟨ha hn, (h n (ha hn)).mp hn⟩,
      fun hn ↦ (h n (mem_read.mp hn).1).mpr (mem_read.mp hn).2⟩
  · rintro rfl n hn
    rw [mem_read, and_iff_right hn]

/-- The set `a` has a code below `y`, and a condition of `g` with domain contained in `y` is related
by `E` to this code and to another code below `y`. -/
@[expose] def Settled (Q C E g a y : ZFSet.{u}) : Prop :=
  ∃ σ ∈ C, Below Q σ y ∧ Coded g σ a ∧ ∃ τ ∈ C, Below Q τ y ∧
    ∃ q ∈ g, dom q ⊆ y ∧ ZFSet.pair q (ZFSet.pair σ τ) ∈ E

theorem Settled.mono {Q C E g a x y : ZFSet.{u}} (h : Settled Q C E g a x) (hxy : x ⊆ y) :
    Settled Q C E g a y :=
  let ⟨σ, h1, h2, h3, τ, h4, h5, q, h6, h7, h8⟩ := h
  ⟨σ, h1, h2.mono hxy, h3, τ, h4, h5.mono hxy, q, h6, h7.trans hxy, h8⟩

/-- The sets with codes below `x` are settled below `y`. -/
@[expose] def Settles (Q C E g W x y : ZFSet.{u}) : Prop :=
  ∀ σ ∈ C, Below Q σ x → ∀ a ∈ W, Coded g σ a → Settled Q C E g a y

section Iteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The poset of the whole iteration. -/
noncomputable abbrev last (S : CSIterSpec M (aleph2In M.carrier)) : ForcingPoset M.carrier :=
  P S (ZFSet.mem_insert _ _)

/-- The generic filter below the stage `α`. -/
noncomputable abbrev part (S : CSIterSpec M (aleph2In M.carrier)) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  upTo S (ZFSet.mem_insert_of_mem _ hα) G

theorem part_generic {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hG : IsGeneric (last S) G) :
    IsGeneric (P S (ZFSet.mem_insert_of_mem _ hα)) (part S hα G) :=
  upTo_generic _ (isOrdinal_aleph2In.isTransitive _ hα) hG

/-- The model of the stage `α`. -/
noncomputable abbrev At {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hG : IsGeneric (last S) G) : CTM.{u} :=
  M.extend _ (part_generic hα hG)

variable (hAll : ProperIteration.AllPic S) (hCH : CHIn M.carrier) (hG : IsGeneric (last S) G)
  {F d : ZFSet.{u}}

/-- The generic filter of the whole iteration, as a set. -/
noncomputable abbrev gs (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  genericSet (last S) G

/-- The codes for sets of natural numbers in the whole iteration. -/
noncomputable abbrev cs (S : CSIterSpec M (aleph2In M.carrier)) : ZFSet.{u} :=
  readCodes M.carrier (last S).P

/-- The domain of a condition is contained in an earlier stage. -/
theorem exists_dom_subset {p : ZFSet.{u}} (hp : p ∈ (last S).P) :
    ∃ α ∈ aleph2In M.carrier, dom p ⊆ α := by
  have := M.model
  have hpM := trans (last S).P_mem hp
  obtain ⟨α, hα, h⟩ := csIter_exists_stage_containing S (C := {p}) (singleton_mem hpM)
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hp)
    (hasInjectionIn_trans (singleton_mem hpM) omega_mem aleph1In_mem
      (isCountableIn_of_isFiniteIn (singleton_mem hpM)
        (by simpa using isFiniteIn_insert hpM (empty_mem _) isFiniteIn_empty))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  exact ⟨α, hα, ((mem_csIterP S (ZFSet.mem_insert_of_mem _ hα)).mp
    (h (ZFSet.mem_singleton.mpr rfl))).2.2.1⟩

include hAll hCH in
theorem aleph2In_last : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier :=
  hAll.alephNatIn_eq hCH hG 2

/-- **Bounding witnesses.** Suppose that for each set `a` of natural numbers in the last model there
is a set `b` such that `E` relates a condition of `G` to all pairs of codes of `a` and `b`. Then
settling the sets of earlier stages is a closure test. -/
theorem closureTest_settles_of_chStages (hStages : ProperIteration.CHStages S)
    (hG : IsGeneric (last S) G) {E : ZFSet.{u}} (hE : E ∈ M.carrier)
    (h : ∀ a ∈ (M.extend _ hG).carrier, a ⊆ ZFSet.omega →
      ∃ b ∈ (M.extend _ hG).carrier, b ⊆ ZFSet.omega ∧ ∀ σ ∈ cs S, ∀ τ ∈ cs S,
        read (gs S G) σ = a → read (gs S G) τ = b →
          ∃ q ∈ G, ZFSet.pair q (ZFSet.pair σ τ) ∈ E) :
    letI := (M.extend _ hG).model
    ClosureTest (M.extend _ hG).carrier (Settles (last S).P (cs S) E (gs S G)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega)) := by
  have := M.model
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := ProperIteration.iter_aleph1 hStages.proper _ hG
  have e2 : aleph2In N = aleph2In M.carrier := hStages.alephNatIn_eq hG 2
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have hQ := hMN (last S).P_mem
  have hC := hMN (readCodes_mem (last S).P_mem)
  have hEN := hMN hE
  have hg : gs S G ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have hW := powersetIn_mem (omega_mem (M := N))
  have hun {a b : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) (hb : b ∈ aleph2In M.carrier) :
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := by
    rcases ZFSet.IsOrdinal.subset_total (hκo.mem ha) (hκo.mem hb) with h | h
    · exact ⟨b, hb, h, fun _ h ↦ h⟩
    · exact ⟨a, ha, fun _ h ↦ h, h⟩
  refine ⟨by unfold Settles Settled Below Coded; zfdef, fun x hx ↦ ?_,
    fun x _ y _ z hz hyz h σ hσ hs a ha hc ↦
      (h σ hσ hs a ha hc).mono ((isOrdinal_aleph2In.mem hz).isTransitive _ hyz)⟩
  rw [e2] at hx
  -- The sets of the stage `x` form a set of size at most `ℵ₁` in the last model.
  have hK := part_generic hx hG
  let V := (At hx hG).carrier
  have hV : TransitiveModel V := (At hx hG).model
  have hVN : V ⊆ N := carrier_upTo (hκo.isTransitive _ hx) hG
  have hAV : powersetIn V ZFSet.omega ∈ V := powersetIn_mem omega_mem
  obtain ⟨e, he, hei⟩ : HasInjectionIn V (powersetIn V ZFSet.omega) (aleph1In V) :=
    hStages.ch hx hK
  have e1V : aleph1In V = aleph1In N := by
    rw [e1]
    exact ProperIteration.iter_aleph1 hStages.proper _ hK
  obtain ⟨β, hβ, hb⟩ := regular_bound (N := N) aleph2In_mem aleph2_regular aleph1In_mem_aleph2In
    (hVN hAV) (e1V ▸ ⟨e, hVN he, hei⟩) (P := Settled (last S).P (cs S) E (gs S G))
    (by unfold Settled Below Coded; zfdef) fun a ha ↦ by
      obtain ⟨haV, haω⟩ := (mem_powersetIn omega_mem).mp ha
      obtain ⟨σ, hσ, hσx, hσa⟩ := exists_read (hκo.isTransitive _ hx) hG haV haω
      obtain ⟨b, hbN, hbω, hab⟩ := h a (hVN haV) haω
      obtain ⟨β₁, hβ₁, h1⟩ := ProperIteration.exists_stage_of_subset hStages.aleph2CC hG
        omega_mem (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hbN hbω
      obtain ⟨τ, hτ, hτβ, hτb⟩ := exists_read (hκo.isTransitive _ hβ₁) hG
        (h1 β₁ hβ₁ fun _ h ↦ h) hbω
      obtain ⟨q, hq, hqE⟩ := hab σ hσ τ hτ hσa hτb
      obtain ⟨β₂, hβ₂, h2⟩ := exists_dom_subset (hG.subset hq)
      obtain ⟨β₃, hβ₃, h13, h23⟩ := hun hβ₁ hβ₂
      obtain ⟨β, hβ, h3, hxβ⟩ := hun hβ₃ hx
      exact ⟨β, e2 ▸ hβ, σ, hσ, hσx.mono hxβ, (coded_iff haω).mpr hσa.symm, τ, hτ,
        hτβ.mono (h13.trans h3), q, (mem_genericSet hG.subset).mpr hq, h2.trans (h23.trans h3), hqE⟩
  have hβM := e2 ▸ hβ
  have hu := union_mem_of_isOrdinal hκo hβM hx
  refine ⟨insert (β ∪ x) (β ∪ x), e2 ▸ isLimitOrdinal_aleph2In.2.2 _ hu, ?_,
    fun σ hσ hσx a ha hc ↦ ?_⟩
  · exact ord_mem_zfSucc_of_subset (hκo.mem hx) (hκo.mem hu)
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  · have haω := ((mem_powersetIn omega_mem).mp ha).2
    obtain rfl := (coded_iff haω).mp hc
    obtain ⟨y, hy, hs⟩ := hb _ ((mem_powersetIn omega_mem).mpr
      ⟨read_mem_stage (hκo.isTransitive _ hx) hG hσ hσx, read_subset⟩)
    exact hs.mono fun z hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr
      (.inl ((hκo.mem hβM).isTransitive _ hy hz)))

include hAll hCH in
@[inherit_doc closureTest_settles_of_chStages]
theorem closureTest_settles {E : ZFSet.{u}} (hE : E ∈ M.carrier)
    (h : ∀ a ∈ (M.extend _ hG).carrier, a ⊆ ZFSet.omega →
      ∃ b ∈ (M.extend _ hG).carrier, b ⊆ ZFSet.omega ∧ ∀ σ ∈ cs S, ∀ τ ∈ cs S,
        read (gs S G) σ = a → read (gs S G) τ = b →
          ∃ q ∈ G, ZFSet.pair q (ZFSet.pair σ τ) ∈ E) :
    letI := (M.extend _ hG).model
    ClosureTest (M.extend _ hG).carrier (Settles (last S).P (cs S) E (gs S G)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega)) :=
  closureTest_settles_of_chStages (hAll.chStages hCH) hG hE h

variable {ι : Type*} [Finite ι]
  {T : ι → Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- At a stage of uncountable cofinality each set of natural numbers has a code below an earlier
stage. -/
theorem exists_early_read {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hb : CountablyBounded (M.extend _ hG).carrier α) {a : ZFSet.{u}}
    (ha : a ∈ (At hα hG).carrier) (haω : a ⊆ ZFSet.omega) :
    ∃ β ∈ α, ∃ σ ∈ cs S, Below (last S).P σ β ∧ read (gs S G) σ = a := by
  have := M.model
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have hQM := (last S).P_mem
  have hQ := hMN hQM
  have hg : gs S G ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  obtain ⟨σ, hσ, hσα, rfl⟩ := exists_read (hκo.isTransitive _ hα) hG ha haω
  obtain ⟨hσM, hσs⟩ := (mem_readCodes hQM).mp hσ
  have hσN := hMN hσM
  have haN : read (gs S G) σ ∈ N := read_mem hg hσN
  have hαM := trans aleph2In_mem hα
  obtain ⟨β, hβ, h⟩ := hb.bound (hMN hαM) haN (isCountableIn_of_subset haN omega_mem read_subset
      (hasInjectionIn_refl omega_mem))
    (P := fun n y ↦ ∃ p ∈ gs S G, ZFSet.pair n p ∈ σ ∧ dom p ⊆ y) (by zfdef) fun n hn ↦ by
      obtain ⟨hnω, p, hp, hnp⟩ := mem_read.mp hn
      have hpP := (ZFSet.pair_mem_prod.mp (hσs hnp)).2
      have hc := ((mem_csIterP S (ZFSet.mem_insert _ _)).mp hpP).2.2.2.1
      obtain ⟨e, he, hei⟩ := hc
      obtain ⟨β, hβ, h⟩ := hb _ (hMN (dom_mem (trans hQM hpP))) (hσα n hnω p hpP hnp)
        ⟨e, hMN he, hei⟩
      exact ⟨β, hβ, p, hp, hnp, h⟩
  have hβM := trans hαM hβ
  have hm {n p : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hp : p ∈ (last S).P) : ZFSet.pair n p ∈
      ZFSet.pairSep (fun n p ↦ ZFSet.pair n p ∈ σ ∧ dom p ⊆ β) ZFSet.omega (last S).P ↔
        ZFSet.pair n p ∈ σ ∧ dom p ⊆ β := by
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨n, hn, p, hp, rfl, h⟩⟩
    obtain ⟨n', -, p', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  refine ⟨β, hβ, ZFSet.pairSep (fun n p ↦ ZFSet.pair n p ∈ σ ∧ dom p ⊆ β) ZFSet.omega (last S).P,
    (mem_readCodes hQM).mpr ⟨pairSep_mem (by zfdef) omega_mem hQM, fun z hz ↦ ?_⟩,
    fun n hn p hp h ↦ ((hm hn hp).mp h).2, ZFSet.ext fun n ↦ ?_⟩
  · obtain ⟨n, hn, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hp⟩
  · rw [mem_read]
    constructor
    · rintro ⟨hn, p, hp, h⟩
      exact mem_read.mpr ⟨hn, p, hp,
        ((hm hn (hG.subset ((mem_genericSet hG.subset).mp hp))).mp h).1⟩
    · intro hn
      obtain ⟨y, hy, p, hp, hnp, hd⟩ := h n hn
      have hαo := hκo.mem hα
      exact ⟨(mem_read.mp hn).1, p, hp, (hm (mem_read.mp hn).1
        (hG.subset ((mem_genericSet hG.subset).mp hp))).mpr
          ⟨hnp, hd.trans ((hαo.mem hβ).isTransitive _ hy)⟩⟩

/-- **Reflection to a stage in a reaching set.** Let `F` be a name and let `T i` be finitely many
first-order relations such that in the last model each set `a` of natural numbers is related by each
`T i` to some set `b`. Then there are arbitrarily large stages `α` of uncountable cofinality in the
reaching set `U` whose models contain relations `R i` with the following properties: `R i` relates
each set of natural numbers in the model to some set, and if `R i` relates `a` to `b`, then `T i`
relates `a` to `b` in all extensions by generic filters which agree with `G` below `α`. -/
theorem exists_reflecting_stage_of_chStages (hStages : ProperIteration.CHStages S)
    (hG : IsGeneric (last S) G) {U : ZFSet.{u}}
    (hU : letI := (M.extend _ hG).model
      Reaching (M.extend _ hG).carrier U) {F : ZFSet.{u}} {d : ι → ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFn : IsName (last S).P F) (hd : ∀ i, d i ∈ M.carrier)
    (hT : ∀ i, PureFormula fun V ρ ↦ T i V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (h : ∀ i, ∀ a ∈ (M.extend _ hG).carrier, a ⊆ ZFSet.omega →
      ∃ b ∈ (M.extend _ hG).carrier, b ⊆ ZFSet.omega ∧
        T i (M.extend _ hG).carrier a b (val G F) (d i))
    {β₀ : ZFSet.{u}} (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ∈ U ∧ β₀ ∈ α ∧
      CountablyBounded (M.extend _ hG).carrier α ∧ ∀ i, ∃ R ∈ (At hα hG).carrier,
        (∀ a ∈ (At hα hG).carrier, a ⊆ ZFSet.omega → ∃ b, ZFSet.pair a b ∈ R) ∧
        ∀ a b, ZFSet.pair a b ∈ R →
          (a ∈ (At hα hG).carrier ∧ a ⊆ ZFSet.omega) ∧ (b ∈ (At hα hG).carrier ∧ b ⊆ ZFSet.omega) ∧
          ∀ H (hH : IsGeneric (last S) H), part S hα H = part S hα G →
            T i (M.extend _ hH).carrier a b (val H F) (d i) := by
  have := M.model
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e2 : aleph2In N = aleph2In M.carrier := hStages.alephNatIn_eq hG 2
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have hQM := (last S).P_mem
  choose E hE hE1 hE2 using fun i ↦ exists_read_relation (P := last S) (hT i) hF hFn (hd i)
  have hcl := closureTest_forall fun i ↦
    closureTest_settles_of_chStages hStages hG (hE i) fun a ha haω ↦ by
      obtain ⟨b, hb, hbω, hab⟩ := h i a ha haω
      refine ⟨b, hb, hbω, fun σ hσ τ hτ h1 h2 ↦ hE2 i G hG σ hσ τ hτ ?_⟩
      rw [h1, h2]
      exact hab
  obtain ⟨α, hα, hαU, hβα, hb, hc⟩ := hU.exists_above hcl (β := β₀) (e2.symm ▸ hβ₀)
  rw [e2] at hα
  have hαs := hκo.isTransitive _ hα
  refine ⟨α, hα, hαU, hβα, hb, fun i ↦ ?_⟩
  have hK := part_generic hα hG
  let V := (At hα hG).carrier
  have hV : TransitiveModel V := (At hα hG).model
  have hMV : M.carrier ⊆ V := subset_genericExtension _ hK.one_mem
  have hVN : V ⊆ N := carrier_upTo hαs hG
  let k := genericSet (P S (ZFSet.mem_insert_of_mem _ hα)) (part S hα G)
  have hk : k ∈ V := genericSet_mem_genericExtension _ hK.toIsFilter
  have hkm (p : ZFSet.{u}) : p ∈ k ↔ p ∈ G ∧ dom p ⊆ α := by
    rw [mem_genericSet hK.subset]
    exact ⟨fun h ↦ ⟨h.2, ((mem_stage_iff (hb := ZFSet.mem_insert _ _) hαs).mp h.1).2⟩,
      fun h ↦ ⟨(mem_stage_iff (hb := ZFSet.mem_insert _ _) hαs).mpr ⟨hG.subset h.1, h.2⟩, h.1⟩⟩
  have hQ := hMV hQM
  have hC := hMV (readCodes_mem hQM)
  have hEV := hMV (hE i)
  have hαV := hMV (trans aleph2In_mem hα)
  have hW := powersetIn_mem (omega_mem (M := V))
  let L (a b : ZFSet.{u}) := ∃ σ ∈ cs S, ∃ τ ∈ cs S, Below (last S).P σ α ∧ Below (last S).P τ α ∧
    Coded k σ a ∧ Coded k τ b ∧ ∃ q ∈ k, ZFSet.pair q (ZFSet.pair σ τ) ∈ E i
  have hL : Definable2 V L := by unfold L Below Coded; zfdef
  have hR {a b : ZFSet.{u}} : ZFSet.pair a b ∈ ZFSet.pairSep L (powersetIn V ZFSet.omega)
      (powersetIn V ZFSet.omega) ↔ (a ∈ V ∧ a ⊆ ZFSet.omega) ∧ (b ∈ V ∧ b ⊆ ZFSet.omega) ∧
        L a b := by
    rw [← mem_powersetIn omega_mem, ← mem_powersetIn omega_mem]
    refine ⟨fun h ↦ ?_, fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨a, h1, b, h2, rfl, h⟩⟩
    obtain ⟨a', h1, b', h2, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  have hread {σ : ZFSet.{u}} (hσ : σ ∈ cs S) (hs : Below (last S).P σ α) :
      read k σ = read (gs S G) σ := read_upTo hαs hG hσ hs
  refine ⟨_, pairSep_mem hL hW hW, fun a ha haω ↦ ?_, fun a b hab ↦ ?_⟩
  · obtain ⟨β, hβ, σ, hσ, hσβ, hσa⟩ := exists_early_read hG hα hb ha haω
    obtain ⟨γ, hγ, hβγ, hs⟩ := hc β hβ
    have hγo := (hκo.mem hα).mem hγ
    obtain ⟨σ', hσ', hσα, hσa', τ, hτ, hτα, q, hq, hqα, hqE⟩ := hs i σ hσ
      (hσβ.mono (hγo.isTransitive _ hβγ)) a ((mem_powersetIn omega_mem).mpr ⟨hVN ha, haω⟩)
        ((coded_iff haω).mpr hσa.symm)
    refine ⟨read k τ, hR.mpr ⟨⟨ha, haω⟩, ⟨read_mem hk (hMV ((mem_readCodes hQM).mp hτ).1),
      read_subset⟩, σ', hσ', τ, hτ, hσα, hτα, (coded_iff haω).mpr ?_,
      (coded_iff read_subset).mpr rfl, q, (hkm q).mpr ⟨(mem_genericSet hG.subset).mp hq, hqα⟩, hqE⟩⟩
    rw [hread hσ' hσα]
    exact (coded_iff haω).mp hσa'
  · obtain ⟨h1, h2, σ, hσ, τ, hτ, hσα, hτα, hσa, hτb, q, hq, hqE⟩ := hR.mp hab
    refine ⟨h1, h2, fun H hH hHG ↦ ?_⟩
    have hqH : q ∈ H := by
      have : q ∈ part S hα G := (mem_genericSet hK.subset).mp hq
      exact (hHG ▸ this : q ∈ part S hα H).2
    have h := (hE1 i q σ τ hqE).2.2.2 H hH hqH
    have hv {ρ : ZFSet.{u}} (hρ : ρ ∈ cs S) (hs : Below (last S).P ρ α) :
        read (genericSet (last S) H) ρ = read k ρ := by
      rw [← read_upTo (hc := ZFSet.mem_insert_of_mem _ hα) hαs hH hρ hs]
      exact congrArg (fun X ↦ read (genericSet _ X) ρ) hHG
    rwa [hv hσ hσα, hv hτ hτα, ← (coded_iff h1.2).mp hσa, ← (coded_iff h2.2).mp hτb] at h

include hAll hCH in
@[inherit_doc exists_reflecting_stage_of_chStages]
theorem exists_reflecting_stage {U : ZFSet.{u}} (hU : letI := (M.extend _ hG).model
    Reaching (M.extend _ hG).carrier U) {F : ZFSet.{u}} {d : ι → ZFSet.{u}} (hF : F ∈ M.carrier)
    (hFn : IsName (last S).P F) (hd : ∀ i, d i ∈ M.carrier)
    (hT : ∀ i, PureFormula fun V ρ ↦ T i V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (h : ∀ i, ∀ a ∈ (M.extend _ hG).carrier, a ⊆ ZFSet.omega →
      ∃ b ∈ (M.extend _ hG).carrier, b ⊆ ZFSet.omega ∧
        T i (M.extend _ hG).carrier a b (val G F) (d i))
    {β₀ : ZFSet.{u}} (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ∈ U ∧ β₀ ∈ α ∧
      CountablyBounded (M.extend _ hG).carrier α ∧ ∀ i, ∃ R ∈ (At hα hG).carrier,
        (∀ a ∈ (At hα hG).carrier, a ⊆ ZFSet.omega → ∃ b, ZFSet.pair a b ∈ R) ∧
        ∀ a b, ZFSet.pair a b ∈ R →
          (a ∈ (At hα hG).carrier ∧ a ⊆ ZFSet.omega) ∧ (b ∈ (At hα hG).carrier ∧ b ⊆ ZFSet.omega) ∧
          ∀ H (hH : IsGeneric (last S) H), part S hα H = part S hα G →
            T i (M.extend _ hH).carrier a b (val H F) (d i) :=
  exists_reflecting_stage_of_chStages (hAll.chStages hCH) hG hU hF hFn hd hT h hβ₀

end Iteration

end TopologyByExample.Forcing.TrivialInPowerRows
