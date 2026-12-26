/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
public import TopologyByExample.Forcing.HereditaryRows.KeptBook
public import TopologyByExample.Forcing.HereditaryRows.ListedBook
public import TopologyByExample.Forcing.RandomTreeIteration.Copy
public import TopologyByExample.Forcing.QSetIteration.Class
import TopologyByExample.Forcing.HereditaryRows.FreeFormula
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.SouslinFree.Ground
import all TopologyByExample.Forcing.QSetIteration.Class
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# An iteration of three kinds of posets

There is a finite support iteration of length `ω₂` in which the relation used at each stage depends
on a listed relation `S` as follows. If `S` is a ccc preorder which settles all relations with
values in a given countable set, then it is used itself. If `S` is a nonempty thin relation, then
the iteration uses the poset of finite free sets. In all other cases it uses the poset of sequences
which avoid narrow sets.

* `IsSettlingOrder`, `Companion`: the rule.
* `Book.exists_companion_book`: the iteration.
* `Companion.good`, `Companion.kept`: the stages are ccc and keep catching families of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler FreePoset

/-- The relation `S` on `ω₁` is a preorder with the largest element `∅`, its antichains are
bounded, and it settles all relations with values in `I`. -/
@[expose] def IsSettlingOrder (N : Set ZFSet.{u}) (W I S : ZFSet.{u}) : Prop :=
  BoundedPreorder N W S ∧ Settles N W I S

/-- The poset used for the listed relation `S`. -/
@[expose] def Companion (N : Set ZFSet.{u}) [TransitiveModel N] (I L R S : ZFSet.{u}) : Prop :=
  (IsSettlingOrder N (aleph1In N) I S ∧ R = S) ∨
  ((S ≠ ∅ ∧ Thin N S) ∧ ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e) ∨
  ((¬IsSettlingOrder N (aleph1In N) I S ∧ ¬(S ≠ ∅ ∧ Thin N S)) ∧
    ∃ e ∈ N, Narrow.IsCopy N ZFSet.omega FS L R (aleph1In N) e)

/-- The parameter of the rule. -/
private noncomputable def param (W I L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair ZFSet.omega (ZFSet.pair FS L))
    (ZFSet.pair I (ZFSet.pair (ZFSet.prod W I) ZFSet.omega))

private theorem param_mem {N : Set ZFSet.{u}} [TransitiveModel N] {W I L : ZFSet.{u}} (hW : W ∈ N)
    (hI : I ∈ N) (hL : L ∈ N) : param W I L ∈ N :=
  pair_mem (pair_mem omega_mem (pair_mem FS_mem hL)) (pair_mem hI
    (pair_mem (prod_mem hW hI) omega_mem))

/-- The first case of the rule with its parameters written out. -/
private def OrderRaw (T : Set ZFSet.{u}) (S W z I WI : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ S) ∧ (∀ ξ ∈ W, ZFSet.pair ξ z ∈ S) ∧
    (∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ S → ZFSet.pair η ζ ∈ S → ZFSet.pair ξ ζ ∈ S) ∧
    ∀ A ∈ T, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ W, ZFSet.pair r p ∈ S ∧ ZFSet.pair r q ∈ S) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ) ∧
  ∀ E ∈ T, E ⊆ WI → (∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ S →
    ∀ i ∈ I, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) → ∀ ζ ∈ W, ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ S ∧
    ∀ i ∈ I, ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ W, ZFSet.pair η ζ' ∈ S → ZFSet.pair η i ∉ E

private theorem orderRaw_iff {N : Set ZFSet.{u}} {S W I : ZFSet.{u}} :
    IsSettlingOrder N W I S ↔ OrderRaw N S W ∅ I (ZFSet.prod W I) :=
  and_congr ⟨fun h ↦ ⟨h.refl, h.top, h.trans, h.bounded⟩,
    fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩ Iff.rfl

/-- The rule is given by a formula. -/
private theorem exists_rule : ∃ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Θ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (I L R S : ZFSet.{u}), I ∈ N → L ∈ N → S ∈ N →
      (Θ N (Avoid.env R S (aleph1In N) (param (aleph1In N) I L)) ↔ Companion N I L R S) := by
  obtain ⟨Φ, Ψ, hΦ, hΨ, hF⟩ := FreePoset.exists_property.{u}
  obtain ⟨Χ, hΧ, hN⟩ := Narrow.exists_property.{u}
  -- the variables are `z, w, WI, I, p, q₂, q₁, R, S, O, c`
  have h1 : PureFormula.{u} fun T ρ ↦ OrderRaw T (ρ 8) (ρ 9) (ρ 0) (ρ 3) (ρ 2) :=
    (pureFormula_preorder.reindex (fun | 0 => 8 | 3 => 9 | _ => 0)).and
      (pureFormula_settles.reindex (fun | 0 => 8 | 3 => 9 | 7 => 3 | _ => 2))
  have h2 := (PureDelta0.isEmpty.{u} 8).toPureFormula.not.and
    (hΦ.reindex (fun | 0 => 7 | 1 => 8 | 2 => 9 | _ => 1))
  have h3 := hΨ.reindex (fun | 0 => 7 | 1 => 8 | 2 => 9 | _ => 1)
  have h4 := hΧ.reindex (fun | 0 => 7 | 1 => 9 | _ => 4)
  have h5 := (PureDelta0.isEmpty.{u} 0).toPureFormula.and
    ((PureDelta0.isPair 2 1 5).toPureFormula.and ((PureDelta0.isPair 3 5 6).toPureFormula.and
      (PureDelta0.isPair 4 6 10).toPureFormula))
  refine ⟨_, (h5.and ((h1.and (PureDelta0.eq 7 8).toPureFormula).or ((h2.and h3).or
    ((h1.not.and h2.not).and h4)))).ex.ex.ex.ex.ex.ex.ex, fun N _ I L R S hI hL hS ↦ ?_⟩
  have hWI := prod_mem (aleph1In_mem (M := N)) hI
  have hp : ZFSet.pair ZFSet.omega (ZFSet.pair FS L) ∈ N :=
    pair_mem omega_mem (pair_mem FS_mem hL)
  -- the formula for the right values of the variables
  let v : ℕ → ZFSet.{u} := envCons ∅ (envCons ZFSet.omega (envCons (ZFSet.prod (aleph1In N) I)
    (envCons I (envCons (ZFSet.pair ZFSet.omega (ZFSet.pair FS L))
      (envCons (ZFSet.pair (ZFSet.prod (aleph1In N) I) ZFSet.omega)
        (envCons (ZFSet.pair I (ZFSet.pair (ZFSet.prod (aleph1In N) I) ZFSet.omega))
          (Avoid.env R S (aleph1In N) (param (aleph1In N) I L))))))))
  obtain ⟨hT, hC⟩ := hF N (v ∘ fun | 0 => 7 | 1 => 8 | 2 => 9 | _ => 1) hS rfl rfl
  have hX := hN N L R (aleph1In N) hL
  have hv : (v ∘ fun | 0 => 7 | 1 => 9 | _ => 4 : ℕ → ZFSet.{u}) =
      FSBook.env R (aleph1In N) (ZFSet.pair ZFSet.omega (ZFSet.pair FS L)) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  rw [← hv] at hX
  have hO := orderRaw_iff (N := N) (S := S) (W := aleph1In N) (I := I)
  have key := or_congr (and_congr_left' (c := R = S) hO) (or_congr
    (and_congr (and_congr Iff.rfl hT.symm : (S ≠ ∅ ∧ Thin N S) ↔ _) hC.symm)
      (and_congr (and_congr (not_congr hO)
        (not_congr (and_congr Iff.rfl hT.symm : (S ≠ ∅ ∧ Thin N S) ↔ _))) hX.symm))
  refine Iff.trans ⟨?_, fun h ↦ ⟨_, pair_mem hI (pair_mem hWI omega_mem), _,
    pair_mem hWI omega_mem, _, hp, _, hI, _, hWI, _, omega_mem, _, empty_mem N,
      ⟨rfl, rfl, rfl, rfl⟩, h⟩⟩ key.symm
  rintro ⟨q₁, -, q₂, -, p, -, I', -, WI, -, w, -, z, -, ⟨hz, hq₂, hq₁, hc⟩, h⟩
  obtain rfl : z = ∅ := hz
  obtain rfl : q₂ = ZFSet.pair WI w := hq₂
  obtain rfl : q₁ = ZFSet.pair I' (ZFSet.pair WI w) := hq₁
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (show param (aleph1In N) I L =
    ZFSet.pair p (ZFSet.pair I' (ZFSet.pair WI w)) from hc)
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h3
  subst h1 h2 h3 h4
  exact h

/-- Under the continuum hypothesis each relation has a companion. -/
private theorem exists_companion {N : Set ZFSet.{u}} [TransitiveModel N] (hCH : CHIn N)
    {I L S : ZFSet.{u}} (hL : L ∈ N) (hS : S ∈ N)
    (hSs : S ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Companion N I L R S := by
  by_cases h1 : IsSettlingOrder N (aleph1In N) I S
  · exact ⟨S, hS, hSs, .inl ⟨h1, rfl⟩⟩
  by_cases h2 : S ≠ ∅ ∧ Thin N S
  · obtain ⟨R, hR, hRs, h⟩ := h2.2.exists_isCopy hCH
    exact ⟨R, hR, hRs, .inr (.inl ⟨h2, h⟩)⟩
  · obtain ⟨R, hR, hRs, h⟩ := Narrow.exists_isCopy hCH hL
    exact ⟨R, hR, hRs, .inr (.inr ⟨⟨h1, h2⟩, h⟩)⟩

namespace Companion

variable {N : Set ZFSet.{u}} [TransitiveModel N] {I L R S : ZFSet.{u}}

private theorem not_both (h : IsSettlingOrder N (aleph1In N) I S) (hT : Thin N S) : False :=
  ZFSet.notMem_empty _ (hT.lt _ _ (h.1.refl ∅ (omega_subset_aleph1In ZFSet.omega_zero)))

/-- A settling order is its own companion. -/
theorem eq_of_isSettlingOrder (h : Companion N I L R S)
    (hS : IsSettlingOrder N (aleph1In N) I S) : R = S := by
  rcases h with ⟨-, h⟩ | ⟨h, -⟩ | ⟨h, -⟩
  exacts [h, (not_both hS h.2).elim, (h.1 hS).elim]

/-- The companion of a nonempty thin relation is a copy of the poset of finite free sets. -/
theorem exists_isCopy (h : Companion N I L R S) (h0 : S ≠ ∅) (hS : Thin N S) :
    ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e := by
  rcases h with ⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
  exacts [(not_both h hS).elim, h, (h.2 ⟨h0, hS⟩).elim]

/-- The companion of the empty relation is a copy of the poset of sequences which avoid narrow
sets. -/
theorem exists_narrow (h : Companion N I L R ∅) :
    ∃ e ∈ N, Narrow.IsCopy N ZFSet.omega FS L R (aleph1In N) e := by
  rcases h with ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, h⟩
  · exact (ZFSet.notMem_empty _ (h.1.refl ∅ (omega_subset_aleph1In ZFSet.omega_zero))).elim
  · exact (h.1 rfl).elim
  · exact h

/-- The relation used by the iteration is a preorder. -/
theorem preorder (h : Companion N I L R S) : (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R) ∧
    (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R) ∧ ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ∀ ζ ∈ aleph1In N, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  rcases h with ⟨h, rfl⟩ | ⟨-, e, -, h⟩ | ⟨-, e, -, h⟩
  · exact ⟨h.1.refl, h.1.top, h.1.trans⟩
  · exact ⟨fun _ ↦ h.refl, fun _ ↦ h.le_zero, fun _ h1 _ h2 _ h3 ↦ h.trans h1 h2 h3⟩
  · exact ⟨fun _ ↦ h.refl, fun _ ↦ h.le_zero (omega_subset_aleph1In ZFSet.omega_zero),
      fun _ h1 _ h2 _ h3 ↦ h.trans h1 h2 h3⟩

/-- Antichains are countable. -/
theorem countable_antichain (h : Companion N I L R S) (hCH : CHIn N) (hL : L ∈ N)
    {A : ZFSet.{u}} (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hanti : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η →
      ¬∃ ρ ∈ aleph1In N, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R) : IsCountableIn N A := by
  rcases h with ⟨h, rfl⟩ | ⟨h, e, he, hc⟩ | ⟨-, e, he, hc⟩
  · obtain ⟨α, hα, hb⟩ := h.1.bounded A hA fun p hp ↦ ⟨hAW hp, hanti p hp⟩
    have hα' := isLimitOrdinal_aleph1In.2.2 α hα
    refine isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hα') (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hα')
    rcases (isOrdinal_aleph1In.mem (hAW hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hα)
      with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hb ξ hξ h).elim]
  · exact hc.countable_antichain h.2 he hA hAW hanti
  · obtain ⟨c, hcN, h1, h2, h3⟩ := hc.exists_clustered hCH hL aleph1In_mem he
    refine ⟨_, restrict_mem hcN hA, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun ξ hξ η hη n hn h4 h5 ↦ ?_⟩
    · obtain ⟨hz, ξ, hξ, n, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, (ZFSet.pair_mem_prod.mp (h1.func.1 hz)).2⟩
    · obtain ⟨n, hn, hu⟩ := h1.func.2 ξ (hAW hξ)
      exact ⟨n, pair_mem_restrict.mpr ⟨hn, hξ⟩, fun m hm ↦ hu m (pair_mem_restrict.mp hm).1⟩
    · by_contra hne
      obtain ⟨ρ, hρ, h⟩ := h3 {ξ, η} (Set.toFinite _) n fun x hx ↦ by
        rcases hx with rfl | rfl
        exacts [(pair_mem_restrict.mp h4).1, (pair_mem_restrict.mp h5).1]
      exact hanti ξ hξ η hη hne ⟨ρ, hρ, h ξ (.inl rfl), h η (.inr rfl)⟩

/-- The relation used by the iteration keeps catching families of subsets of `I`, or settles the
relations with values in `I`. -/
theorem keepsCatching_or_settles (h : Companion N I L R S) (hCH : CHIn N) (hL : L ∈ N) (hR : R ∈ N)
    (hRs : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (hI : I ∈ N) (hIc : IsCountableIn N I) :
    (∀ r ∈ N, ∀ E, (∀ e ∈ E, e ⊆ I) → Spined N (aleph1In N) I r E →
      Catches (aleph1In N) r E N → KeepsCatching N (aleph1In N) R r E) ∨
      Settles N (aleph1In N) I R := by
  obtain ⟨hrefl, -, htr⟩ := h.preorder
  rcases h with ⟨h, rfl⟩ | ⟨h, e, he, hc⟩ | ⟨-, e, he, hc⟩
  · exact .inr h.2
  · exact .inl fun r hr E hE hs h' ↦ hc.keepsCatching h.2 hR he hI hIc hE hr hs h'
  · obtain ⟨c, hcN, h1, -⟩ := hc.exists_clustered hCH hL aleph1In_mem he
    refine .inl fun r hr E _ hs h' ↦ h1.keepsCatching hr hR hcN hrefl (fun ξ η ζ h2 h3 ↦ ?_) hs h'
    obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hRs h2)
    exact htr ξ hξ η hη ζ (ZFSet.pair_mem_prod.mp (hRs h3)).2 h2 h3

end Companion

namespace Book

variable {M : CTM.{u}}

/-- The relation used at the stage `α` is the companion of the relation with the name `F`. -/
@[expose] def UsesCompanion (B : Book M) (I L F : ZFSet.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Companion (M.extend _ hK).carrier I L (B.rel hα K) (B.listed (B.index_lt hα) F K)

/-- The stages do not change the first uncountable cardinal. -/
theorem aleph1_stage (B : Book M) {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset hα) K) : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK

/-- **The iteration.** Each stage uses the companion of some relation, and the companion of each
relation is used at arbitrarily late stages. -/
theorem exists_companion_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) {I L : ZFSet.{u}}
    (hI : I ∈ M.carrier) (hL : L ∈ M.carrier) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier,
        B.UsesCompanion I L F hα) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ B.UsesCompanion I L F hα := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨Θ, hΘ, hspec⟩ := exists_rule.{u}
  have hsp (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) {S : ZFSet.{u}}
      (hS : S ∈ (M.extend _ hK).carrier) : Θ (M.extend _ hK).carrier
        (Avoid.env R S (aleph1In M.carrier) (param (aleph1In M.carrier) I L)) ↔
          Companion (M.extend _ hK).carrier I L R S := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rw [← B.aleph1_stage (B.index_lt hα) hK]
    exact hspec _ I L R S (hs hI) (hs hL) hS
  obtain ⟨B, h1, h2⟩ := exists_companions M hGCH hΘ (param_mem aleph1In_mem hI hL)
    fun B α hα K hK S hS hSs ↦ by
      have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have ha := B.aleph1_stage (B.index_lt hα) hK
      obtain ⟨R, hR, hRs, h⟩ := exists_companion (I := I) (B.chIn_stage hCH hα hK) (hs hL) hS
        (ha.symm ▸ hSs)
      exact ⟨R, hR, ha ▸ hRs, (hsp B hα hK R hS).mpr h⟩
  have hl (B : Book M) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      B.listed (B.index_lt hα) F K ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  refine ⟨B, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨F, hF, h⟩ := h1 α hα
    exact ⟨F, hF, fun K hK ↦ (hsp B hα hK _ (hl B hα hF hK)).mp (h K hK)⟩
  · obtain ⟨α, hα, hγα, h⟩ := h2 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (hsp B hα hK _ (hl B hα hF hK)).mp (h K hK)⟩

variable {B : Book M} {I L F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}

/-- The relations used by the iteration are ccc preorders. -/
theorem UsesCompanion.good (h : B.UsesCompanion I L F hα) (hCH : CHIn M.carrier)
    (hL : L ∈ M.carrier) : B.Good α := by
  have hF := name_mem (B := B) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) := by
    refine (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) hF).mpr fun K hK ↦ ?_
    obtain ⟨h1, h2, h3⟩ := (h K hK).preorder
    rw [B.aleph1_stage (B.index_lt hα) hK] at h1 h2 h3
    refine ⟨h1, h2, fun ξ η ζ h4 h5 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h4
    exact h3 ξ hξ η hη ζ (mem_fsEvalRel.mp h5).2.1 h4 h5
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hα) hF hpre
    (fsIter_hasCCC M B.mem B.func α (B.index_lt hα))).mpr fun K hK A hA hanti ↦ ?_⟩
  have ha := B.aleph1_stage (B.index_lt hα) hK
  refine (h K hK).countable_antichain (B.chIn_stage hCH hα hK)
    (subset_genericExtension _ hK.one_mem hL) hA (ha.symm ▸ hanti.1) fun p hp q hq hpq ⟨r, hr, h⟩ ↦
      hanti.2 p hp q hq hpq ⟨r, by rw [ha] at hr; exact hr, h.1, h.2⟩

/-- All stages of the iteration keep catching families of subsets of `I`, or add no subset of
`I`. -/
theorem kept_of_companions (hCH : CHIn M.carrier) (hL : L ∈ M.carrier) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I)
    (h : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier,
      B.UsesCompanion I L F hα) : B.Kept I := by
  intro β hβ _ K hK
  obtain ⟨F, -, h⟩ := h β hβ
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have ha := B.aleph1_stage (B.index_lt hβ) hK
  have := (h K hK).keepsCatching_or_settles (B.chIn_stage hCH hβ hK) (hs hL)
    (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs (name_mem (B := B) hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)) (fun z hz ↦
        ha.symm ▸ (ZFSet.mem_sep.mp (show z ∈ fsEvalRel _ _ _ from hz)).1) (hs hI)
        (let ⟨i, hi, h⟩ := hIc; ⟨i, hs hi, h⟩)
  rwa [ha] at this

end Book

end TopologyByExample.Forcing
