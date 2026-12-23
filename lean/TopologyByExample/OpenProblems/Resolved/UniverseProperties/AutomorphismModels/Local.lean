/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Glue
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Reflect
import TopologyByExample.Forcing.Internal.Selector

/-!
# Reflection of locally induced automorphisms

Let `N ⊆ N'` be transitive models of ZFC and let `F` in `N'` lift an automorphism of the subsets of
`ω` modulo finite sets.

* `LocalTo`: a relation in `N` which induces `F` on the subsets of `a` in `N` does so in `N'`, and
  if some relation in `N'` induces `F` on the subsets of `a` in `N'`, then some relation in `N`
  does. In particular, if `F` is not induced on `a` in `N'`, then it is not in `N`.
* `exists_witnessFunction`: some function in `N'` on the subsets of `ω` has the property that
  `LocalTo N N'` holds for every transitive model `N ⊆ N'` which is closed under this function.
* `exists_inducesMap`: if `F` reflects to `N` in this sense and is induced on a family of sets which
  is not meagre in `N`, and `N'` contains a suitable Cohen real over `N`, then a relation with
  finite rows in `N'` induces `F`.
* `exists_closureTest`, `exists_localTest`: for iterations with finite supports, all closed stages
  of uncountable cofinality are closed under a given function on reals of the last model.

The first three results do not refer to an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

variable {N N' : Set ZFSet.{u}} {Φ : Set ℕ → Set ℕ} {a : Set ℕ} {g : Set (ℕ × ℕ)} {F : ZFSet.{u}}

theorem InducedOn.mono {b : Set ℕ} (h : InducedOn N' Φ a g) (hN : N ⊆ N') (hb : b ⊆ a) :
    InducedOn N Φ b g := ⟨h.1, fun Δ hΔ hΔb ↦ h.2 Δ (hN hΔ) (hΔb.trans hb)⟩

/-- The induced parts of `Φ` are the same in `N` and in `N'`, for sets and relations in `N`. -/
structure LocalTo (N N' : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) : Prop where
  /-- Relations in `N` which induce `Φ` in `N` do so in `N'`. -/
  extend : ∀ a g, FilterMiller.Real N a → FilterMiller.Real N g → InducedOn N Φ a g →
    InducedOn N' Φ a g
  /-- If `Φ` is induced on `a` in `N'`, then it is induced by a relation in `N`. -/
  exists_mem : ∀ a, FilterMiller.Real N a →
    (∃ g, FilterMiller.Real N' g ∧ InducedOn N' Φ a g) →
      ∃ g, FilterMiller.Real N g ∧ InducedOn N' Φ a g

/-- **Reflection of "induced on `a`".** -/
theorem LocalTo.exists_iff (h : LocalTo N N' Φ) (hN : N ⊆ N') (ha : FilterMiller.Real N a) :
    (∃ g, FilterMiller.Real N g ∧ InducedOn N Φ a g) ↔
      ∃ g, FilterMiller.Real N' g ∧ InducedOn N' Φ a g :=
  ⟨fun ⟨g, hg, h1⟩ ↦ ⟨g, hN hg, h.extend a g ha hg h1⟩, fun h1 ↦
    let ⟨g, hg, h2⟩ := h.exists_mem a ha h1; ⟨g, hg, h2.mono hN Subset.rfl⟩⟩

/-- **Reflection of "not induced on `a`"**, in the form used by `ReflectsTo.exists_killing`. -/
theorem LocalTo.not_induced (h : LocalTo N N' Φ) (hN : N ⊆ N') (ha : FilterMiller.Real N a)
    (hn : ¬ ∃ g, FilterMiller.Real N' g ∧ InducedOn N' Φ a g) :
    ¬ ∃ g : ℕ → Set ℕ, FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ g p.1} ∧ (∀ i, (g i).Finite) ∧
      ∀ Δ, FilterMiller.Real N Δ → Δ ⊆ a → addMap g Δ =* Φ Δ :=
  fun ⟨_, h1, h2, h3⟩ ↦ hn ((h.exists_iff hN ha).mp ⟨_, h1, h2, h3⟩)

section Definability

variable [TransitiveModel N]

private theorem st_rd' {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega) : st (rd ℕ x) = x := by
  ext y
  rw [mem_st]
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact hn
  · intro hy
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (h hy)
    exact ⟨n, hy, rfl⟩

private theorem st_mem {α : Type} [Coded α] {A : Set α} (hA : FilterMiller.Real N A) :
    st A ∈ powersetIn N ZFSet.omega := (mem_powersetIn omega_mem).mpr ⟨hA, st_subset A⟩

/-- The values of a function of the model on sets of numbers are definable. -/
theorem ofFun_sterm (hF : F ∈ N)
    (hf : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    {T : (ℕ → ZFSet.{u}) → Set ℕ} (hT : STerm N T) : STerm N (fun ρ ↦ ofFun F (T ρ)) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hp := powersetIn_mem (omega_mem (M := N))
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ F) :=
    ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have h3 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ n : ℕ, n ∈ rd ℕ (ρ 1) ↔ n ∈ T (fun n ↦ ρ (n + 3))) :=
    all_coded (.iff (Term.mem (v 0) (.ofDef (.var 2)))
      (Term.mem (v 0) hT.shift.shift.shift.shift))
  have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ powersetIn N ZFSet.omega,
      ∃ y ∈ powersetIn N ZFSet.omega, ZFSet.pair x y ∈ F ∧
        (∀ n : ℕ, n ∈ rd ℕ x ↔ n ∈ T (fun n ↦ ρ (n + 1))) ∧ de ℕ (ρ 0) ∈ rd ℕ y) :=
    .bex_const trans hp (.bex_const trans hp (.and h1 (.and h3
      (Term.mem (v 2) (.ofDef (.var 0))))))
  refine h2.of_iff fun ρ hρ ↦ ?_
  have hr := st_mem (hT.real_of fun n ↦ hρ (n + 1))
  constructor
  · rintro ⟨x, hx, y, -, hxy, he, hn⟩
    have h3 : st (T fun n ↦ ρ (n + 1)) = x := by
      rw [← Set.ext he, st_rd' ((mem_powersetIn omega_mem).mp hx).2]
    change de ℕ (ρ 0) ∈ ofFun F (T fun n ↦ ρ (n + 1))
    rw [ofFun, h3, ← (pair_mem_iff_apply hf hx).mp hxy]
    exact hn
  · exact fun hn ↦ ⟨_, hr, _, apply_mem_codomain hf hr, (pair_mem_iff_apply hf hr).mpr rfl,
      fun n ↦ by rw [rd_st], hn⟩

theorem img_sterm {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} {T : (ℕ → ZFSet.{u}) → Set ℕ}
    (hg : STerm N g) (hT : STerm N T) : STerm N (fun ρ ↦ img (g ρ) (T ρ)) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h : STerm N (fun ρ ↦ {j : ℕ | ∃ l : ℕ, l ∈ T ρ ∧ (l, j) ∈ g ρ}) :=
    .setOf (ex_coded (.and (Term.mem (v 0) hT.shift.shift)
      (Term.mem (.prodMk (v 0) (v 1)) hg.shift.shift)))
  convert h using 2 with ρ
  ext j
  exact mem_img

theorem almostEq_def {S T : (ℕ → ZFSet.{u}) → Set ℕ} (hS : STerm N S) (hT : STerm N T) :
    DefinablePred N (fun ρ ↦ S ρ =* T ρ) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h : DefinablePred N (fun ρ ↦ ∃ m : ℕ, ∀ n : ℕ, m ≤ n → (n ∈ S ρ ↔ n ∈ T ρ)) :=
    ex_coded (all_coded (.imp (Term.le (v 1) (v 0)) (.iff (Term.mem (v 0) hS.shift.shift)
      (Term.mem (v 0) hT.shift.shift))))
  exact h.of_iff fun ρ _ ↦ by rw [almostEq_iff_eventually, eventually_atTop]

private theorem finite_def {A : Set ℕ} : A.Finite ↔ ∃ m, ∀ j, j ∈ A → j ≤ m :=
  ⟨fun h ↦ h.bddAbove, fun ⟨m, h⟩ ↦ (Set.finite_Iic m).subset h⟩

theorem rows_def {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hg : STerm N g) :
    DefinablePred N (fun ρ ↦ ∀ l, {j | (l, j) ∈ g ρ}.Finite) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h : DefinablePred N (fun ρ ↦ ∀ l : ℕ, ∃ m : ℕ, ∀ j : ℕ, (l, j) ∈ g ρ → j ≤ m) :=
    all_coded (ex_coded (all_coded (.imp (Term.mem (.prodMk (v 2) (v 0)) hg.shift.shift.shift)
      (Term.le (v 0) (v 1)))))
  exact h.of_iff fun ρ _ ↦ forall_congr' fun l ↦
    (finite_def (A := {j | (l, j) ∈ g ρ})).symm

theorem InducedOn.definable (hF : F ∈ N)
    (hf : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    {a : (ℕ → ZFSet.{u}) → Set ℕ} {g : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (ha : STerm N a)
    (hg : STerm N g) : DefinablePred N (fun ρ ↦ InducedOn N (ofFun F) (a ρ) (g ρ)) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hT : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd ℕ (ρ 0)) := .ofDef (.var 0)
  exact .and (rows_def hg) (all_real (.imp (all_coded (.imp (Term.mem (v 0) (.ofDef (.var 1)))
    (Term.mem (v 0) ha.shift.shift))) (almostEq_def (img_sterm hg.shift hT)
      (ofFun_sterm hF hf hT))))

end Definability

/-! ### The function of witnesses -/

/-- The relation and the set coded by one set of triples. -/
@[expose] def relPart (X : Set (ℕ × ℕ × ℕ)) : Set (ℕ × ℕ) := {p | (0, p.1, p.2) ∈ X}

@[expose, inherit_doc relPart] def setPart (X : Set (ℕ × ℕ × ℕ)) : Set ℕ := {l | (1, l, 0) ∈ X}

/-- The set of triples which codes a relation and a set. -/
@[expose] def join (g : Set (ℕ × ℕ)) (a : Set ℕ) : Set (ℕ × ℕ × ℕ) :=
  {q | (q.1 = 0 ∧ q.2 ∈ g) ∨ (q.1 = 1 ∧ q.2.1 ∈ a)}

@[simp] theorem relPart_join : relPart (join g a) = g := by
  ext p
  simp [relPart, join]

@[simp] theorem setPart_join : setPart (join g a) = a := by
  ext p
  simp [setPart, join]

theorem relPart_sterm [TransitiveModel N] {X : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ)}
    (hX : STerm N X) : STerm N (fun ρ ↦ relPart (X ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  exact .setOf (Term.mem (.prodMk (.const 0) (.prodMk w.fst w.snd)) hX.shift)

theorem setPart_sterm [TransitiveModel N] {X : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ × ℕ)}
    (hX : STerm N X) : STerm N (fun ρ ↦ setPart (X ρ)) :=
  .setOf (Term.mem (.prodMk (.const 1) (.prodMk (.ofDef (.var 0)) (.const 0))) hX.shift)

theorem real_join [TransitiveModel N] (hg : FilterMiller.Real N g) (ha : FilterMiller.Real N a) :
    FilterMiller.Real N (join g a) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  exact STerm.real (.setOf (.or (.and (Term.eq w.fst (.const 0)) (Term.mem w.snd (.const hg)))
    (.and (Term.eq w.fst (.const 1)) (Term.mem w.snd.fst (.const ha)))))

/-- **The function of witnesses.** For each function `F` in `N'` on the subsets of `ω` there is a
function `W` in `N'` such that the induced parts of `F` are the same in `N'` and in each transitive
model `N ⊆ N'` closed under `W`. -/
theorem exists_witnessFunction [TransitiveModel N'] (hF : F ∈ N')
    (hf : ZFSet.IsFunc (powersetIn N' ZFSet.omega) (powersetIn N' ZFSet.omega) F) :
    ∃ W ∈ N', ZFSet.IsFunc (powersetIn N' ZFSet.omega) (powersetIn N' ZFSet.omega) W ∧
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], N ⊆ N' →
        (∀ x ∈ powersetIn N ZFSet.omega, apply W x ∈ N) → LocalTo N N' (ofFun F) := by
  classical
  have hp := powersetIn_mem (omega_mem (M := N'))
  have hX (k : ℕ) : STerm N' (fun ρ : ℕ → ZFSet.{u} ↦ rd (ℕ × ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  have v (k : ℕ) : Term N' (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hd : Definable2 N' (fun x y ↦
      (¬ InducedOn N' (ofFun F) (setPart (rd _ x)) (relPart (rd _ x)) →
        (∀ l, {j | (l, j) ∈ relPart (rd _ x)}.Finite) →
          (∀ l : ℕ, l ∈ setPart (rd _ y) → l ∈ setPart (rd _ x)) ∧
            ¬ img (relPart (rd _ x)) (setPart (rd _ y)) =* ofFun F (setPart (rd _ y))) ∧
      ((∃ g, FilterMiller.Real N' g ∧ InducedOn N' (ofFun F) (setPart (rd _ x)) g) →
        InducedOn N' (ofFun F) (setPart (rd _ x)) (relPart (rd _ y)))) := by
    have h0 := setPart_sterm (hX 0)
    have h1 := setPart_sterm (hX 1)
    have h2 := relPart_sterm (hX 0)
    exact .and (.imp (InducedOn.definable hF hf h0 h2).not (.imp (rows_def h2)
      (.and (all_coded (.imp (Term.mem (v 0) (setPart_sterm (hX 2)))
        (Term.mem (v 0) (setPart_sterm (hX 1)))))
        (almostEq_def (img_sterm h2 h1) (ofFun_sterm hF hf h1)).not)))
      (.imp (ex_real (InducedOn.definable hF hf h1 (.ofDef (.var 0))))
        (InducedOn.definable hF hf h0 (relPart_sterm (hX 1))))
  obtain ⟨W, hW, hWf, hWs⟩ := exists_selector_of_definable hp hp hd fun x hx ↦ by
    have h1 : ∃ Δ, FilterMiller.Real N' Δ ∧
        (¬ InducedOn N' (ofFun F) (setPart (rd _ x)) (relPart (rd _ x)) →
          (∀ l, {j | (l, j) ∈ relPart (rd _ x)}.Finite) → Δ ⊆ setPart (rd _ x) ∧
            ¬ img (relPart (rd _ x)) Δ =* ofFun F Δ) := by
      by_contra! hno
      obtain ⟨h1, h2, -⟩ := hno ∅ (show st ∅ ∈ N' from by
        convert empty_mem N'
        ext y
        simp [mem_st])
      refine h1 ⟨h2, fun Δ hΔ hs ↦ (hno Δ hΔ).2.2 hs⟩
    have h2 : ∃ g, FilterMiller.Real N' g ∧
        ((∃ g, FilterMiller.Real N' g ∧ InducedOn N' (ofFun F) (setPart (rd _ x)) g) →
          InducedOn N' (ofFun F) (setPart (rd _ x)) g) := by
      by_cases h : ∃ g, FilterMiller.Real N' g ∧ InducedOn N' (ofFun F) (setPart (rd _ x)) g
      · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec.2⟩
      · refine ⟨∅, (show st ∅ ∈ N' from ?_), fun h' ↦ (h h').elim⟩
        convert empty_mem N'
        ext y
        simp [mem_st]
    obtain ⟨Δ, h3, h4⟩ := h1
    obtain ⟨g, h5, h6⟩ := h2
    refine ⟨st (join g Δ), st_mem (real_join h5 h3), ?_⟩
    simp only [rd_st, relPart_join, setPart_join]
    exact ⟨h4, h6⟩
  refine ⟨W, hW, hWf, fun N _ hN hcl ↦ ⟨fun a g ha hg hi ↦ ?_, fun a ha hi ↦ ?_⟩⟩
  · by_contra hn
    have hx := st_mem (real_join hg ha)
    have h1 := (hWs _ (powersetIn_mono hN hx)).1
    simp only [rd_st, relPart_join, setPart_join] at h1
    obtain ⟨h2, h3⟩ := h1 hn hi.1
    exact h3 (hi.2 _ (setPart_sterm (.ofDef (.const (hcl _ hx)))).real h2)
  · have hx := st_mem (real_join (show FilterMiller.Real N (∅ : Set (ℕ × ℕ)) from by
      change st ∅ ∈ N
      convert empty_mem N
      ext y
      simp [mem_st]) ha)
    have h1 := (hWs _ (powersetIn_mono hN hx)).2
    simp only [rd_st, setPart_join] at h1
    exact ⟨_, (relPart_sterm (.ofDef (.const (hcl _ hx)))).real, h1 hi⟩

/-! ### The last step -/

section Last

variable [TransitiveModel N] [TransitiveModel N']

/-- A lifted automorphism of a model reflects to the model itself. -/
theorem ReflectsTo.self (hF : F ∈ N)
    (hf : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F) : ReflectsTo N F := by
  have h : below N F = F := by
    ext z
    rw [below, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hf.1 h, h⟩⟩
  exact ⟨h.symm ▸ hF, h.symm ▸ hf, h.symm ▸ hL⟩

/-- On the sets in the model a function agrees with its restriction. -/
theorem ReflectsTo.ofFun_below (h : ReflectsTo N F) (hF : Forcing.IsFunction F) {A : Set ℕ}
    (hA : FilterMiller.Real N A) : ofFun (below N F) A = ofFun F A := by
  have h1 := (pair_mem_iff_apply h.func (st_mem hA)).mpr rfl
  rw [ofFun, ofFun, apply_eq_of_mem hF (pair_mem_below.mp h1).2]

theorem ReflectsTo.inducedOn_iff (h : ReflectsTo N F) (hF : Forcing.IsFunction F) :
    InducedOn N (ofFun (below N F)) a g ↔ InducedOn N (ofFun F) a g :=
  and_congr_right fun _ ↦ forall_congr' fun Δ ↦ forall_congr' fun hΔ ↦ by
    rw [h.ofFun_below hF hΔ]

/-- A relation which induces the automorphism on all sets gives a relation in the model. -/
theorem InducedOn.exists_inducesMap (hg : FilterMiller.Real N g)
    (hf : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (h : InducedOn N (ofFun F) univ g) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  let G := ZFSet.sep (fun z ↦ ∃ a ∈ (ZFSet.omega : ZFSet.{u}), ∃ b ∈ (ZFSet.omega : ZFSet.{u}),
    z = ZFSet.pair a b ∧ (de ℕ a, de ℕ b) ∈ g) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hG : G ∈ N := by
    have h1 : Definable2 N (fun a b ↦ (de ℕ a, de ℕ b) ∈ g) :=
      Term.mem (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))) (.const hg)
    exact sep_mem_of_definable (by zfdef [h1]) (prod_mem omega_mem omega_mem)
  have hm {l j : ℕ} : ZFSet.pair (zfNat l) (zfNat j) ∈ G ↔ (l, j) ∈ g := by
    have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, a, -, b, -, he, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [hd, hd] at h1
    · exact fun h1 ↦ ⟨⟨zfNat_mem_omega l, zfNat_mem_omega j⟩, _, zfNat_mem_omega l, _,
        zfNat_mem_omega j, rfl, by rwa [hd, hd]⟩
  refine ⟨G, hG, ZFSet.sep_subset, fun m hm' ↦ ?_, fun x hx x' _ hxx ↦ ?_⟩
  · obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm'
    obtain ⟨b, hb⟩ := finite_def.mp (h.1 l)
    refine ⟨_, zfNat_mem_omega b, fun n hn hbn h1 ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact absurd (hb n (hm.mp h1)) (not_le.mpr (zfNat_mem_iff.mp hbn))
  · obtain ⟨hxN, hxs⟩ := (mem_powersetIn omega_mem).mp hx
    have h1 := h.2 (rd ℕ x) (show st _ ∈ N from (st_rd' hxs).symm ▸ hxN) (subset_univ _)
    rw [ofFun, st_rd' hxs, ← (pair_mem_iff_apply hf hx).mp hxx, almostEq_iff_eventually,
      eventually_atTop] at h1
    obtain ⟨b, hb⟩ := h1
    refine ⟨_, zfNat_mem_omega b, fun n hn hbn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine Iff.trans ?_ ((hb n (zfNat_mem_iff.mp hbn).le).trans Iff.rfl)
    rw [mem_img]
    constructor
    · rintro ⟨m, hmx, h2⟩
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp (hxs hmx)
      exact ⟨l, hmx, hm.mp h2⟩
    · exact fun ⟨l, hl, h2⟩ ↦ ⟨zfNat l, hl, hm.mpr h2⟩

/-- **From locally induced to induced.** Let the lifted automorphism `F` of `N'` reflect to `N`,
with the same induced parts. Let `F` be induced in `N` on a family of sets which is not meagre: for
each function `f` in `N` some set of the family contains infinitely many intervals `[n, f n)`. Let
`N'` contain a Cohen real over `N` such that countably many names in `N` match each one-to-one
partial function in `N` which induces `F` on the subsets of its domain, and also its converse. Then
a relation with finite rows in `N'` induces `F`. -/
theorem exists_inducesMap (hN : N ⊆ N')
    (hf : ZFSet.IsFunc (powersetIn N' ZFSet.omega) (powersetIn N' ZFSet.omega) F)
    (h : ReflectsTo N F) (h' : ReflectsTo N' F) (hl : LocalTo N N' (ofFun F)) {x : Set ℕ}
    (hx : CohenOver N x) (hxN : FilterMiller.Real N' x)
    {E : Set (ℕ × (ℕ × Finset ℕ) × ℕ × ℕ)} (hE : CohenNames N x E)
    (hlarge : ∀ f : ℕ → ℕ, FilterMiller.Real N {p : ℕ × ℕ | p.2 = f p.1} →
      ∃ a, FilterMiller.Real N a ∧ (∃ g, FilterMiller.Real N g ∧ InducedOn N (ofFun F) a g) ∧
        ∀ m, ∃ n, m ≤ n ∧ ∀ l, n ≤ l → l < f n → l ∈ a)
    (hmatch : ∀ H, FilterMiller.Real N H → PartialInj H →
      InducedOn N' (ofFun F) (domain H) H →
        (∃ i m, Matches x E i m H) ∧ ∃ i m, Matches x E i m (swap H)) :
    ∃ G ∈ N', G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N' ZFSet.omega) ZFSet.omega F G := by
  have hF := isFunction_of_isFunc hf
  obtain ⟨hΦ, hm, hs⟩ := h.partialAut hF
  have hX : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have hd : Definable1 N (fun X ↦ PartialInj (rd (ℕ × ℕ) X) ∧
      InducedOn N (ofFun (below N F)) (domain (rd (ℕ × ℕ) X)) (rd (ℕ × ℕ) X)) :=
    .and (all_coded (.imp (Term.mem (w 0) hX.shift) (all_coded (.imp
      (Term.mem (w 0) hX.shift.shift)
        (.iff (Term.eq (w 1).fst (w 0).fst) (Term.eq (w 1).snd (w 0).snd))))))
      (InducedOn.definable h.mem h.func (.setOf (ex_coded (Term.mem (.prodMk (v 1) (v 0))
        hX.shift.shift))) hX)
  have hW := sep_mem_of_definable hd (powersetIn_mem (omega_mem (M := N)))
  have hWm {X : ZFSet.{u}} (hX : X ∈ ZFSet.sep (fun X ↦ PartialInj (rd (ℕ × ℕ) X) ∧
      InducedOn N (ofFun (below N F)) (domain (rd (ℕ × ℕ) X)) (rd (ℕ × ℕ) X))
        (powersetIn N ZFSet.omega)) : FilterMiller.Real N (rd (ℕ × ℕ) X) ∧
      PartialInj (rd (ℕ × ℕ) X) ∧
        InducedOn N' (ofFun F) (domain (rd (ℕ × ℕ) X)) (rd (ℕ × ℕ) X) := by
    obtain ⟨h1, h2, h3⟩ := ZFSet.mem_sep.mp hX
    have h4 : FilterMiller.Real N (rd (ℕ × ℕ) X) := real_rd ((mem_powersetIn omega_mem).mp h1).1
    exact ⟨h4, h2, hl.extend _ _ (real_domain h4) h4 ((h.inducedOn_iff hF).mp h3)⟩
  have hlarge' : LargeDomains N {X | X ∈ ZFSet.sep (fun X ↦ PartialInj (rd (ℕ × ℕ) X) ∧
      InducedOn N (ofFun (below N F)) (domain (rd (ℕ × ℕ) X)) (rd (ℕ × ℕ) X))
        (powersetIn N ZFSet.omega)} := by
    refine .of_intervals fun f hf ↦ ?_
    obtain ⟨a, ha, ⟨g, hg, hi⟩, h1⟩ := hlarge f hf
    obtain ⟨H, hH, hHi, hd, hfin, hH'⟩ := exists_partialInj (g := fun l ↦ {j | (l, j) ∈ g})
      hN hx hxN (h'.partialAut hF).1 hs ha hg hi.1 (hl.extend a g ha hg hi).2
    have hsub (Δ) (hΔ : FilterMiller.Real N Δ) (hs : Δ ⊆ domain H) :
        img H Δ =* ofFun F Δ := hH' Δ (hN hΔ) (hs.trans hd)
    refine ⟨st H, ZFSet.mem_sep.mpr ⟨st_mem hH, ?_⟩, fun m ↦ ?_⟩
    · rw [rd_st, h.inducedOn_iff hF]
      exact ⟨hHi, hHi.finite_rows, hsub⟩
    · obtain ⟨b, hb⟩ := finite_def.mp hfin
      obtain ⟨n, hn, h2⟩ := h1 (max m (b + 1))
      refine ⟨n, (le_max_left _ _).trans hn, fun l hl hlf ↦ ?_⟩
      rw [rd_st]
      by_contra hno
      have := hb l ⟨h2 l hl hlf, hno⟩
      have := (le_max_right m (b + 1)).trans hn
      omega
  obtain ⟨H, hH, hHi, hH'⟩ := exists_global hN hx hxN hΦ hm hs hW (fun X hX ↦ (hWm hX).2.1)
    (fun X hX ↦ (hWm hX).2.2.2) hlarge' hE
    fun X hX ↦ let ⟨h1, h2, h3⟩ := hWm hX; hmatch _ h1 h2 h3
  exact (hl.extend univ H (STerm.real (.setOf (.prop' True))) hH
    ⟨hHi.finite_rows, fun Δ hΔ _ ↦ hH' Δ hΔ⟩).exists_inducesMap (hN hH) hf

end Last

/-! ### Iterations with finite supports -/

section Iteration

variable {M : CTM.{u}} {E α : ZFSet.{u}} {B : Book M} {G : Set ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- For each function on the subsets of `ω` in the last model, all stages which pass a closure test
in the ground model are closed under the function. -/
theorem exists_closureTest (hE : RealNames M.carrier E) (hCH : CHIn M.carrier) {W : ZFSet.{u}}
    (hW : W ∈ St hG B.index_top)
    (hWf : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) W) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        ∀ x ∈ powersetIn (St hG (B.index_lt hα)) ZFSet.omega,
          apply W x ∈ St hG (B.index_lt hα) := by
  have hN := ground_subset hG B.index_top
  have hs := gs_mem hG B.index_top
  have h1 := hE.definable hN hs
  have h2 := hN (aleph2In_mem (M := M.carrier))
  have hp := powersetIn_mem (omega_mem (M := St hG B.index_top))
  have hm {i : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier) :
      realAt E (gs (G := G) B.index_top) i ∈ powersetIn (St hG B.index_top) ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hE.realAt_mem hN hs hi, realAt_subset⟩
  have he {i x : ZFSet.{u}} (hx : x ∈ powersetIn (St hG B.index_top) ZFSet.omega)
      (h : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ x ↔
        i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) B.index_top) i)
      (hi : i ∈ aleph2In M.carrier) : x = realAt E (gs (G := G) B.index_top) i :=
    ZFSet.ext fun n ↦ ⟨fun hn ↦ ((h n (((mem_powersetIn omega_mem).mp hx).2 hn)).mp hn).2,
      fun hn ↦ (h n (realAt_subset hn)).mpr ⟨hi, hn⟩⟩
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 hp
    (P := fun i y ↦ ∃ x ∈ powersetIn (St hG B.index_top) ZFSet.omega, (∀ n ∈ (ZFSet.omega :
      ZFSet.{u}), n ∈ x ↔ i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) B.index_top) i) ∧
        ZFSet.pair x y ∈ W) (by zfdef [h1]) fun i hi ↦
      ⟨_, apply_mem_codomain hWf (hm hi), _, hm hi, fun n _ ↦ (and_iff_right hi).symm,
        (pair_mem_iff_apply hWf (hm hi)).mpr rfl⟩
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  refine ⟨_, (hE.closureTest hCH).and (ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain hff hi, (pair_mem_iff_apply hff hi).mpr rfl⟩),
    fun α hα hb hcl x hx ↦ ?_⟩
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hRC : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  obtain ⟨h3, h4⟩ := (mem_powersetIn omega_mem).mp hx
  obtain ⟨i, hi, rfl⟩ := hE.exists_realAt_stage hG hα hb hRC h3 h4
  have hfi : apply f i ∈ α := by
    obtain ⟨γ, -, hiγ, h5⟩ := hcl i hi
    obtain ⟨j, hj, h6⟩ := h5.2 i hiγ
    exact (pair_mem_iff_apply hff (hαs hi)).mp h6 ▸ hj
  obtain ⟨y, hy, h5, h6⟩ := hus i (hαs hi)
  have h7 : apply W (realAt E (gs (G := G) B.index_top) i) = apply u i := by
    rw [← he hy h5 (hαs hi)]
    exact ((pair_mem_iff_apply hWf hy).mp h6).symm
  rw [hE.realAt_stage hG hα hRC hi, h7, ← hfs i (hαs hi), ← hE.realAt_stage hG hα hRC hfi]
  exact hE.realAt_mem (ground_subset hG (B.index_lt hα)) (gs_mem hG (B.index_lt hα)) (hαs hfi)

/-- **Reflection of locally induced automorphisms to stages.** The induced parts of a function in
the last model are the same at all stages which pass a closure test in the ground model. -/
theorem exists_localTest (hE : RealNames M.carrier E) (hCH : CHIn M.carrier) {F : ZFSet.{u}}
    (hF : F ∈ St hG B.index_top)
    (hf : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        LocalTo (St hG (B.index_lt hα)) (St hG B.index_top) (ofFun F) := by
  obtain ⟨W, hW, hWf, h⟩ := exists_witnessFunction hF hf
  obtain ⟨P, hP, h1⟩ := exists_closureTest hG hE hCH hW hWf
  exact ⟨P, hP, fun α hα hb hcl ↦ h _ (st_mono hG B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα)) (h1 α hα hb hcl)⟩

end Iteration

end TopologyByExample.TrivialAutomorphisms
