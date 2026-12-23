/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Chain
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Fillers
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Miller.ReflectBound
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.OCAZFC.Books
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer

/-!
# The poset of a sealed tower keeps earlier unfilled towers

Let `W` be filtered by models `N ε`, `ε < ω₁`, and take the poset of the tower of a coded run. If a
tower of functions belongs to the models `N ε` for all late `ε` and has no filler in them, then it
has no filler in the generic extension of `W` by the poset (`CodedRun.unfilled`).

This is not true for all unfilled towers of `W`: let `(B ξ, X ξ)` be the tower of the run. The
functions which take `n` in `B ξ` to `2 n + 1` if `n` belongs to `X ξ`, and to `2 n` if not, form a
tower which is filled by the generic set.

For the proof, a filler `r` in the extension is given by a sequence of dense sets of conditions. For
some countable ordinal `δ` the parts of these sets below `δ` belong to `N (ε δ)` and are predense in
the whole poset. So `r` has a table in `N (ε δ)` for the countable poset of the tower before `δ`.
The generic filter gives a filter on this poset which meets all dense sets of `N (ε δ)`, although
it need not be generic over `W`. Since the poset is countable, `r` is not a filler.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing IndependentSplitting

/-- Conditions of a tower with a common extension have a common extension in the poset of the
tower. -/
theorem exists_common_extension {T : Set Cond} (hT : IsTower T) {p q r : Cond}
    (hp : p ∈ towerPoset T) (hq : q ∈ towerPoset T) (h : Extends r p) (h' : Extends r q) :
    ∃ s ∈ towerPoset T, Extends s p ∧ Extends s q := by
  have key {p q : Cond} (hp : p.2 ⊆ p.1) (hq : q.2 ⊆ q.1) (h : Extends r p) (h' : Extends r q)
      {t t' : Cond} (ht' : t' ∈ T) (hb : Below t t') (h1 : p.1 =* t.1)
      (h2 : ∀ᶠ n in atTop, n ∈ t.1 → (n ∈ p.2 ↔ n ∈ t.2)) (h3 : q.1 =* t'.1)
      (h4 : ∀ᶠ n in atTop, n ∈ t'.1 → (n ∈ q.2 ↔ n ∈ t'.2)) :
      ∃ s ∈ towerPoset T, Extends s p ∧ Extends s q := by
    rw [almostEq_iff_eventually] at h1 h3
    refine ⟨(p.1 ∪ q.1, p.2 ∪ q.2), ⟨union_subset_union hp hq, t', ht',
      almostEq_iff_eventually.mpr ?_, ?_⟩, ⟨subset_union_left, fun n hn ↦ ?_⟩,
      ⟨subset_union_right, fun n hn ↦ ?_⟩⟩
    · filter_upwards [h1, h3, hb] with n h1 h3 hb
      exact ⟨fun h ↦ h.elim (fun h ↦ (hb (h1.mp h)).1) h3.mp, fun h ↦ .inr (h3.mpr h)⟩
    · filter_upwards [h1, h2, h4, hb] with n h1 h2 h4 hb hn
      refine ⟨fun h ↦ h.elim (fun h ↦ ?_) (h4 hn).mp, fun h ↦ .inr ((h4 hn).mpr h)⟩
      have h5 := h1.mp (hp h)
      exact (hb h5).2.mp ((h2 h5).mp h)
    · exact ⟨fun h5 ↦ h5.elim id fun h5 ↦ (h.2 n hn).mp ((h'.2 n (hq h5)).mpr h5), .inl⟩
    · exact ⟨fun h5 ↦ h5.elim (fun h5 ↦ (h'.2 n hn).mp ((h.2 n (hp h5)).mpr h5)) id, .inr⟩
  obtain ⟨hp, t, ht, h1, h2⟩ := hp
  obtain ⟨hq, t', ht', h3, h4⟩ := hq
  rcases hT.linear t ht t' ht' with hb | hb
  · exact key hp hq h h' ht' hb h1 h2 h3 h4
  · obtain ⟨s, hs, h5, h6⟩ := key hq hp h' h ht hb h3 h4 h1 h2
    exact ⟨s, hs, h6, h5⟩

namespace CodedRun

variable {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
  {N : ZFSet.{u} → Set ZFSet.{u}} [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}}
  {ε : ZFSet.{u} → ZFSet.{u}} {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)} {U : ZFSet.{u} → Set (ℕ × ℕ)}

/-- The part below `δ` of a sequence of sets of conditions belongs to the model of the
stage `δ`. -/
theorem real_parts (h : CodedRun W N F ε G U) (hN : Filtration W N) {α : Type} [Coded α]
    {δ S : ZFSet.{u}} (hδ : δ ∈ aleph1In W) (hS : S ∈ N (ε δ)) :
    FilterMiller.Real (N (ε δ)) {q : Idx × α | ∃ ζ ∈ δ, ∃ i' : Idx,
      ZFSet.pair ζ (en (q.2, i')) ∈ S ∧ gcond U ζ i' = cond (stream (G δ)) q.1} := by
  have hδN : δ ∈ N (ε δ) := by
    obtain ⟨f, hf, hff, -⟩ := hN.aleph1 _ (h.run.idx δ hδ) δ hδ
    have h1 := dom_mem (M := N (ε δ)) hf
    rwa [dom_eq_of_isFunc hff] at h1
  obtain ⟨e, he, he1, he2⟩ := h.table δ hδ
  have hG : STerm (N (ε δ)) (fun _ ↦ G δ) := .const (h.code δ hδ)
  -- the variables are `i''`, `n`, `i'`, `ζ`, `q`
  have hd : FilterMiller.Real (N (ε δ)) {q : Idx × α | ∃ ζ ∈ δ, ∃ i' : Idx, ∃ n : ℕ, ∃ i'' : Idx,
      ZFSet.pair ζ (en n) ∈ e ∧ ZFSet.pair ζ (en (q.2, i')) ∈ S ∧ i''.2 = i'.2 ∧
        ((i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) ∧
          Extends (cond (stream (G δ)) q.1) (cond (stream (G δ)) i'') ∧
            Extends (cond (stream (G δ)) i'') (cond (stream (G δ)) q.1)} := by
    have w (k : ℕ) : Term (N (ε δ)) (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × α) (ρ k)) := .ofDef (.var k)
    have h1 : DefinablePred (N (ε δ)) (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i' : Idx, ∃ n : ℕ, ∃ i'' : Idx,
        ZFSet.pair (ρ 0) (en n) ∈ e ∧ ZFSet.pair (ρ 0) (en ((de (Idx × α) (ρ 1)).2, i')) ∈ S ∧
          i''.2 = i'.2 ∧ ((i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) ∧
            Extends (cond (stream (G δ)) (de (Idx × α) (ρ 1)).1) (cond (stream (G δ)) i'') ∧
              Extends (cond (stream (G δ)) i'') (cond (stream (G δ)) (de (Idx × α) (ρ 1)).1)) :=
      ex_coded (ex_coded (ex_coded
        (.and (pair_en_def he (.var 3) (.ofDef (.var 1)))
          (.and (pair_en_def hS (.var 3) (.prodMk (w 4).snd (.ofDef (.var 2))))
            (.and (Term.eq (.snd (.ofDef (.var 0))) (.snd (.ofDef (.var 2))))
              (.and (.or (.and (Term.eq (.fst (.ofDef (.var 2))) (.const 0))
                (Term.eq (.fst (.ofDef (.var 0))) (.const 0)))
                  (.and (.not (Term.eq (.fst (.ofDef (.var 2))) (.const 0)))
                    (Term.eq (.fst (.ofDef (.var 0))) (Term.succ (.ofDef (.var 1))))))
                (.and (cond_extends hG (w 4).fst hG (.ofDef (.var 0)))
                  (cond_extends hG (.ofDef (.var 0)) hG (w 4).fst))))))))
    exact STerm.real (.setOf (.bex_const trans hδN h1))
  have key {ζ : ZFSet.{u}} (hζ : ζ ∈ δ) {i' i'' : Idx} {n : ℕ} (hn : ZFSet.pair ζ (en n) ∈ e)
      (h2 : i''.2 = i'.2) (h3 : (i'.1 = 0 ∧ i''.1 = 0) ∨ (¬ i'.1 = 0 ∧ i''.1 = n + 1)) :
      gcond U ζ i' = cond (stream (G δ)) i'' := by
    have h4 : stream (copies (U ζ)) i'.1 = stream (G δ) i''.1 := by
      rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · rw [h3, h4]
        rfl
      · rw [h4, he2 ζ hζ n hn]
        obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h3
        rw [hk]
        rfl
    unfold gcond cond
    rw [h4, h2]
  have hsub (i : Idx) : (cond (stream (G δ)) i).2 ⊆ (cond (stream (G δ)) i).1 := fun _ hn ↦ hn.1
  convert hd using 1
  ext ⟨i, a⟩
  constructor
  · rintro ⟨ζ, hζ, i', h1, h2⟩
    obtain ⟨n, hn⟩ := he1 ζ hζ
    by_cases h3 : i'.1 = 0
    · have h4 := key hζ (i' := i') (i'' := (0, i'.2)) hn rfl (.inl ⟨h3, rfl⟩)
      refine ⟨ζ, hζ, i', n, (0, i'.2), hn, h1, rfl, .inl ⟨h3, rfl⟩, ?_, ?_⟩ <;>
        rw [← h4, h2] <;> exact .refl _
    · have h4 := key hζ (i' := i') (i'' := (n + 1, i'.2)) hn rfl (.inr ⟨h3, rfl⟩)
      refine ⟨ζ, hζ, i', n, (n + 1, i'.2), hn, h1, rfl, .inr ⟨h3, rfl⟩, ?_, ?_⟩ <;>
        rw [← h4, h2] <;> exact .refl _
  · rintro ⟨ζ, hζ, i', n, i'', hn, h1, h2, h3, h4, h5⟩
    exact ⟨ζ, hζ, i', h1, (key hζ hn h2 h3).trans (eq_of_extends (hsub _) (hsub _) h5 h4)⟩

/-- **Countable predense parts, with a bound and a second sequence.** The ordinal `δ` can be chosen
above a given one, and such that the part below `δ` of a second set belongs to the model of the
stage `δ`. -/
theorem exists_sealed_above (h : CodedRun W N F ε G U) (hN : Filtration W N) {α : Type} [Coded α]
    {S S₁ δ₀ : ZFSet.{u}} (hS : S ∈ W) (hSs : S ⊆ ZFSet.prod (aleph1In W) ZFSet.omega)
    (hS₁ : S₁ ∈ W) (hS₁s : S₁ ⊆ ZFSet.prod (aleph1In W) ZFSet.omega) (hδ₀ : δ₀ ∈ aleph1In W)
    (hd : ∀ a : α, ∀ ξ ∈ aleph1In W, ∀ i : Idx, ∃ ζ ∈ aleph1In W, ∃ i' : Idx,
      ZFSet.pair ζ (en (a, i')) ∈ S ∧ Extends (gcond U ζ i') (gcond U ξ i)) :
    ∃ δ ∈ aleph1In W, δ₀ ∈ δ ∧ S₁ ∩ ZFSet.prod δ ZFSet.omega ∈ N (ε δ) ∧ ∀ a : α,
      IsPredense (fullPoset W U)
        {p | ∃ ζ ∈ δ, ∃ i' : Idx, ZFSet.pair ζ (en (a, i')) ∈ S ∧ gcond U ζ i' = p} := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  obtain ⟨f, hf, hff, hcap⟩ := hN.capture S hS hSs
  obtain ⟨f₁, hf₁, hff₁, hcap₁⟩ := hN.capture S₁ hS₁ hS₁s
  let R (γ β : ZFSet.{u}) : Prop := ((∃ y ∈ β, ZFSet.pair γ y ∈ f) ∧
    ∃ y ∈ β, ZFSet.pair γ y ∈ f₁) ∧ ∀ c : α × Idx,
      ∃ ζ ∈ β, ∃ i' : Idx, ZFSet.pair ζ (en (c.1, i')) ∈ S ∧ Extends (gcond U ζ i') (gcond U γ c.2)
  have hR : Definable2 W R := by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ (∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ f) ∧
        ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ f₁) := by zfdef
    exact .and h1 (all_coded (.bex' (.var 2) (ex_coded (.and
      (pair_en_def hS (.var 1) (.prodMk (.fst (.ofDef (.var 2))) (.ofDef (.var 0))))
      (gcond_extends h.fam 1 3 (.ofDef (.var 0)) (.snd (.ofDef (.var 2))))))))
  obtain ⟨C, -, hC, hcl⟩ := exists_club_closed hR fun γ hγ ↦ by
    obtain ⟨β, hβ, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In
      hω (isCountableIn_omega (M := W)) (P := fun c ζ ↦ ∃ i' : Idx,
        ZFSet.pair ζ (en ((de (α × Idx) c).1, i')) ∈ S ∧
          Extends (gcond U ζ i') (gcond U γ (de (α × Idx) c).2))
      (by
        have hγ' : STerm W (fun _ ↦ copies (U γ)) := .const (STerm.real_of (copies_sterm h.fam 0)
          (ρ := fun _ ↦ γ) fun _ ↦ trans hO hγ)
        exact ex_coded (.and (pair_en_def hS (.var 2) (.prodMk (.fst (.ofDef (.var 1)))
          (.ofDef (.var 0)))) (cond_extends (copies_sterm h.fam 2) (.ofDef (.var 0)) hγ'.shift
            (.snd (.ofDef (.var 1)))))) fun c _ ↦ hd _ γ hγ _
    have h1 := succ_mem_aleph1 (apply_mem_codomain hff hγ)
    have h2 := succ_mem_aleph1 (apply_mem_codomain hff₁ hγ)
    refine ⟨_, union_mem_aleph1In (union_mem_aleph1In h1 h2) hβ, ⟨⟨apply f γ,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))),
      (pair_mem_iff_apply hff hγ).mpr rfl⟩, apply f₁ γ,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))),
      (pair_mem_iff_apply hff₁ hγ).mpr rfl⟩, fun c ↦ ?_⟩
    obtain ⟨ζ, hζ, h2⟩ := hb (en c) (en_mem_omega c)
    rw [de_en] at h2
    exact ⟨ζ, ZFSet.mem_union.mpr (.inr hζ), h2⟩
  obtain ⟨δ, hδC, hδ₀δ⟩ := hC.2.1 δ₀ hδ₀
  have hδ := hC.1 hδC
  have hδs := ho.isTransitive _ hδ
  obtain ⟨h0, hcl⟩ := hcl δ hδC
  have hcapt {f S : ZFSet.{u}} (hff : ZFSet.IsFunc (aleph1In W) (aleph1In W) f)
      (hcap : ∀ δ ∈ aleph1In W, ∀ ε ∈ aleph1In W, (∀ ξ ∈ δ, apply f ξ ∈ ε) →
        S ∩ ZFSet.prod δ ZFSet.omega ∈ N ε)
      (hfδ : ∀ ξ ∈ δ, ∃ β ∈ δ, ∃ β' ∈ β, ∃ y ∈ β', ZFSet.pair ξ y ∈ f) :
      S ∩ ZFSet.prod δ ZFSet.omega ∈ N (ε δ) := by
    refine hcap δ hδ _ (h.run.idx δ hδ) fun ξ hξ ↦ ?_
    obtain ⟨β, hβ, β', hβ', y, hy, hξy⟩ := hfδ ξ hξ
    rw [pair_mem_iff_apply hff (hδs hξ)] at hξy
    exact mem_trans_aleph1 (h.run.idx δ hδ) (hξy ▸ mem_trans_aleph1 hδ
      (mem_trans_aleph1 (hδs hβ) hy hβ') hβ) (h.above δ hδ)
  have hS' := hcapt hff hcap fun ξ hξ ↦ by
    obtain ⟨β, hβ, -, β', hβ', ⟨h1, -⟩, -⟩ := hcl ξ hξ
    exact ⟨β, hβ, β', hβ', h1⟩
  have hS₁' := hcapt hff₁ hcap₁ fun ξ hξ ↦ by
    obtain ⟨β, hβ, -, β', hβ', ⟨-, h1⟩, -⟩ := hcl ξ hξ
    exact ⟨β, hβ, β', hβ', h1⟩
  refine ⟨δ, hδ, hδ₀δ, hS₁', fun a ↦ h.run.sealed hN hδ ⟨?_, fun p hp ↦ ?_⟩ ?_ _ ho
    (fun _ h ↦ h) hδs⟩
  · rintro _ ⟨ζ, hζ, i', -, rfl⟩
    exact gcond_mem hζ i'
  · obtain ⟨ξ, hξ, i, rfl⟩ := exists_gcond h0 hp
    obtain ⟨β, hβ, -, β', hβ', -, h1⟩ := hcl ξ hξ
    obtain ⟨ζ, hζ, i', h2, h3⟩ := h1 (a, i)
    exact ⟨_, ⟨ζ, mem_trans_aleph1 hδ (mem_trans_aleph1 (hδs hβ) hζ hβ') hβ, i', h2, rfl⟩, h3⟩
  · have h1 : FilterMiller.Real (N (ε δ)) {i : Idx | (i, a) ∈ {q : Idx × α | ∃ ζ ∈ δ, ∃ i' : Idx,
        ZFSet.pair ζ (en (q.2, i')) ∈ S ∩ ZFSet.prod δ ZFSet.omega ∧
          gcond U ζ i' = cond (stream (G δ)) q.1}} :=
      STerm.real (.setOf (Term.mem (.prodMk (.ofDef (.var 0)) (.const a))
        (.const (h.real_parts hN hδ hS'))))
    refine (congrArg (FilterMiller.Real (N (ε δ))) (Set.ext fun i ↦ ?_)).mpr h1
    refine exists_congr fun ζ ↦ and_congr_right fun hζ ↦ exists_congr fun i' ↦
      and_congr_left fun _ ↦ ?_
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod]
    exact (and_iff_left ⟨hζ, en_mem_omega _⟩).symm

end CodedRun

/-- The relation `π` shows that the preorder `R` of `P` is equivalent to the poset of the tower with
the codes `U`: it relates the elements of `P` to numbers of conditions. -/
structure TowerRel (W : Set ZFSet.{u}) [TransitiveModel W] (P R : ZFSet.{u})
    (U : ZFSet.{u} → Set (ℕ × ℕ)) (π : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  mem : π ∈ W
  /-- Each element of the preorder has a condition. -/
  total : ∀ p ∈ P, ∃ ξ ∈ aleph1In W, ∃ i : Idx, ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π
  /-- Each condition is obtained. -/
  surj : ∀ ξ ∈ aleph1In W, ∀ i : Idx, ∃ p ∈ P, ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π
  /-- The orders agree. -/
  le_iff : ∀ p ∈ P, ∀ q ∈ P, ∀ ξ ∈ aleph1In W, ∀ ζ ∈ aleph1In W, ∀ i k : Idx,
    ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π → ZFSet.pair q (ZFSet.pair ζ (en k)) ∈ π →
      (ZFSet.pair q p ∈ R ↔ Extends (gcond U ζ k) (gcond U ξ i))

section Countable

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The order of the conditions of a countable tower, as a relation between numbers. -/
@[expose] def countRel (t : ℕ → Cond) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ Extends (cond t (de Idx x)) (cond t (de Idx y))) ZFSet.omega ZFSet.omega

theorem mem_countRel {t : ℕ → Cond} {x y : ZFSet.{u}} : ZFSet.pair x y ∈ countRel t ↔
    x ∈ (ZFSet.omega : ZFSet.{u}) ∧ y ∈ (ZFSet.omega : ZFSet.{u}) ∧
      Extends (cond t (de Idx x)) (cond t (de Idx y)) := Filling.pair_mem_pairSep

theorem countRel_mem {t : ℕ → Cond} (ht : TowerIn N t) : countRel t ∈ N := by
  have h : Definable2 N (fun x y ↦ Extends (cond t (de Idx x)) (cond t (de Idx y))) :=
    ht.extends_def ht (.ofDef (.var 0)) (.ofDef (.var 1))
  exact pairSep_mem h omega_mem omega_mem

/-- The posets of countable towers have no names for fillers. -/
theorem noFill_countRel {t : ℕ → Cond} (ht : TowerIn N t) :
    NoFill N ZFSet.omega (countRel t) := by
  have hω := omega_mem (M := N)
  have hr (p : ZFSet.{u}) (hp : p ∈ (ZFSet.omega : ZFSet.{u})) : ZFSet.pair p p ∈ countRel t :=
    mem_countRel.mpr ⟨hp, hp, .refl _⟩
  refine LinkedRel.noFill ⟨ZFSet.pairSep (fun x y ↦ x = y) ZFSet.omega ZFSet.omega,
    pairSep_mem (by zfdef) hω hω,
    fun p hp ↦ ⟨p, hp, Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩⟩,
    fun n _ p hp q hq h1 h2 ↦ ?_⟩ hω (countRel_mem ht) hr fun p hp q hq r hr h1 h2 ↦
      mem_countRel.mpr ⟨hp, hr, (mem_countRel.mp h1).2.2.trans (mem_countRel.mp h2).2.2⟩
  obtain rfl := (Filling.pair_mem_pairSep.mp h1).2.2
  obtain rfl := (Filling.pair_mem_pairSep.mp h2).2.2
  exact ⟨q, hq, hr q hq, hr q hq⟩

end Countable

namespace CodedRun

variable {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
  {N : ZFSet.{u} → Set ZFSet.{u}} [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}}
  {ε : ZFSet.{u} → ZFSet.{u}} {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)} {U : ZFSet.{u} → Set (ℕ × ℕ)}
  {P R π S : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The numbers of the conditions of the tower before `δ` which are extended by elements of the
filter. -/
@[expose] def trace (G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)) (U : ZFSet.{u} → Set (ℕ × ℕ))
    (W : Set ZFSet.{u}) [TransitiveModel W] (H : Set ZFSet.{u}) (π δ : ZFSet.{u}) :
    Set ZFSet.{u} :=
  {n | n ∈ (ZFSet.omega : ZFSet.{u}) ∧ ∃ q ∈ H, ∃ ξ ∈ aleph1In W, ∃ i : Idx,
    ZFSet.pair q (ZFSet.pair ξ (en i)) ∈ π ∧
      Extends (gcond U ξ i) (cond (stream (G δ)) (de Idx n))}

theorem pi_def (hπ : π ∈ W) (k l : ℕ) {t : (ℕ → ZFSet.{u}) → Idx} (ht : Term W t) :
    DefinablePred W (fun ρ ↦ ZFSet.pair (ρ k) (ZFSet.pair (ρ l) (en (t ρ))) ∈ π) := by
  have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ (k + 1)) (ZFSet.pair (ρ (l + 1)) (ρ 0)) ∈ π) := by zfdef
  have h : DefinablePred W (fun ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), de Idx n = t ρ ∧
      ZFSet.pair (ρ k) (ZFSet.pair (ρ l) n) ∈ π) :=
    .bex_const trans omega_mem (.and (Term.eq (.ofDef (.var 0)) ht.shift) h1)
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
  rintro ⟨n, hn, h1, h2⟩
  rwa [← h1, en_de hn]

/-- The trace of the generic filter meets the dense sets of the model of the stage `δ`. -/
theorem filterOver_trace (h : CodedRun W N F ε G U) (hN : Filtration W N)
    (hX : IsGenExt W W' P R H) (hT : TowerRel W P R U π) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In W) :
    FilterOver (N (ε δ)) ZFSet.omega (countRel (stream (G δ))) (trace G U W H π δ) := by
  have ht := h.run.towerIn δ hδ
  have ho := isOrdinal_aleph1In (M := W)
  have hrange := h.run.range_eq δ hδ
  have hsub := hN.sub _ (h.run.idx δ hδ)
  refine ⟨omega_mem, countRel_mem ht, fun p hp ↦ mem_countRel.mpr ⟨hp, hp, .refl _⟩,
    fun p hp q hq r hr h1 h2 ↦ mem_countRel.mpr
      ⟨hp, hr, (mem_countRel.mp h1).2.2.trans (mem_countRel.mp h2).2.2⟩, fun p hp ↦ hp.1,
    fun a ⟨ha, q, hq, ξ, hξ, i, h1, h2⟩ b ⟨hb, q', hq', ξ', hξ', i', h1', h2'⟩ ↦ ?_,
    fun D hD hd ↦ ?_⟩
  · obtain ⟨s, hs, h3, h4⟩ := hX.directed q hq q' hq'
    have hsP := hX.subset s hs
    obtain ⟨ζ, hζ, k, h5⟩ := hT.total s hsP
    have h6 := (hT.le_iff q (hX.subset q hq) s hsP ξ hξ ζ hζ i k h1 h5).mp h3
    have h7 := (hT.le_iff q' (hX.subset q' hq') s hsP ξ' hξ' ζ hζ i' k h1' h5).mp h4
    obtain ⟨r, hr, h8, h9⟩ := exists_common_extension ht.tower (cond_mem (de Idx a))
      (cond_mem (de Idx b)) (h6.trans h2) (h7.trans h2')
    obtain ⟨j, rfl⟩ := exists_cond ht.sub hr
    refine ⟨en j, en_mem_omega j, mem_countRel.mpr ⟨en_mem_omega j, ha, ?_⟩,
      mem_countRel.mpr ⟨en_mem_omega j, hb, ?_⟩⟩ <;> rwa [de_en]
  · -- the conditions below members of the dense set
    let D' : Set Cond := {p | p ∈ towerPoset (range (stream (G δ))) ∧
      ∃ i : Idx, en i ∈ D ∧ Extends p (cond (stream (G δ)) i)}
    have hDd (i : Idx) : ∃ i', en i' ∈ D ∧
        Extends (cond (stream (G δ)) i') (cond (stream (G δ)) i) := by
      obtain ⟨q, hq, hqω, h1⟩ := hd (en i) (en_mem_omega i)
      refine ⟨de Idx q, by rwa [en_de hqω], ?_⟩
      have := (mem_countRel.mp h1).2.2
      rwa [de_en] at this
    have hDen (t : (ℕ → ZFSet.{u}) → Idx) (ht : Term (N (ε δ)) t) :
        DefinablePred (N (ε δ)) (fun ρ ↦ en (t ρ) ∈ D) := by
      have h1 : DefinablePred (N (ε δ)) (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ D) := by zfdef
      have h2 : DefinablePred (N (ε δ)) (fun ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
          de Idx n = t ρ ∧ n ∈ D) :=
        .bex_const trans omega_mem (.and (Term.eq (.ofDef (.var 0)) ht.shift) h1)
      refine h2.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
      rintro ⟨n, hn, h1, h2⟩
      rwa [← h1, en_de hn]
    have hdense : IsDense (towerPoset (range (stream (G δ)))) D' := ⟨fun p hp ↦ hp.1, fun p hp ↦ by
      obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
      obtain ⟨i', h1, h2⟩ := hDd i
      exact ⟨_, ⟨cond_mem i', i', h1, .refl _⟩, h2⟩⟩
    have hreal : FilterMiller.Real (N (ε δ)) {i : Idx | cond (stream (G δ)) i ∈ D'} := by
      have h1 : FilterMiller.Real (N (ε δ)) {i : Idx | ∃ i' : Idx, en i' ∈ D ∧
          Extends (cond (stream (G δ)) i) (cond (stream (G δ)) i')} :=
        STerm.real (.setOf (ex_coded (.and (hDen _ (.ofDef (.var 0)))
          (ht.extends_def ht (.ofDef (.var 1)) (.ofDef (.var 0))))))
      refine (congrArg (FilterMiller.Real (N (ε δ))) (Set.ext fun i ↦ ?_)).mpr h1
      exact and_iff_right (cond_mem i)
    have hpre : IsPredense (fullPoset W U) D' :=
      h.run.sealed hN hδ (hrange ▸ hdense) hreal _ ho (fun _ h ↦ h) (ho.isTransitive _ hδ)
    have hO := aleph1In_mem (M := W)
    have hDW := hsub hD
    have hGW : STerm W (fun _ ↦ G δ) := .const (hsub (h.code δ hδ))
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ D, n ∈ (ZFSet.omega : ZFSet.{u}) ∧
        ∃ ξ ∈ aleph1In W, ∃ i : Idx, ZFSet.pair (ρ 0) (ZFSet.pair ξ (en i)) ∈ π ∧
          Extends (gcond U ξ i) (cond (stream (G δ)) (de Idx n))) :=
      have h0 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ (ZFSet.omega : ZFSet.{u})) := by
        zfdef
      have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i : Idx,
          ZFSet.pair (ρ 2) (ZFSet.pair (ρ 0) (en i)) ∈ π ∧
            Extends (gcond U (ρ 0) i) (cond (stream (G δ)) (de Idx (ρ 1)))) :=
        ex_coded (.and (pi_def hT.mem 3 1 (.ofDef (.var 0)))
          (cond_extends (copies_sterm h.fam 1) (.ofDef (.var 0)) hGW (.ofDef (.var 2))))
      .bex_const trans hDW (.and h0 (.bex_const trans hO h2))
    obtain ⟨q, hq, n, hn, hnω, h2⟩ := hX.meets_dense (Φ := fun q ↦ ∃ n ∈ D,
      n ∈ (ZFSet.omega : ZFSet.{u}) ∧ ∃ ξ ∈ aleph1In W, ∃ i : Idx,
        ZFSet.pair q (ZFSet.pair ξ (en i)) ∈ π ∧
          Extends (gcond U ξ i) (cond (stream (G δ)) (de Idx n))) h1 fun q hq ↦ by
      obtain ⟨ξ, hξ, i, h3⟩ := hT.total q hq
      obtain ⟨_, ⟨-, i', hi', h4⟩, r, hr, h5, h6⟩ := hpre _ (gcond_mem hξ i)
      obtain ⟨ζ, hζ, k, rfl⟩ := exists_gcond zero_mem_aleph1 hr
      obtain ⟨q', hq', h7⟩ := hT.surj ζ hζ k
      exact ⟨q', hq', (hT.le_iff q hq q' hq' ξ hξ ζ hζ i k h3 h7).mpr h5, en i', hi',
        en_mem_omega _, ζ, hζ, k, h7, by rw [de_en]; exact h6.trans h4⟩
    exact ⟨n, ⟨hnω, q, hq, h2⟩, hn⟩

/-- **Earlier unfilled towers stay unfilled.** -/
theorem unfilled (h : CodedRun W N F ε G U) (hN : Filtration W N) (hX : IsGenExt W W' P R H)
    (hT : TowerRel W P R U π) {δ₀ : ZFSet.{u}} (hδ₀ : δ₀ ∈ aleph1In W)
    (hS : ∀ η ∈ aleph1In W, δ₀ ⊆ η → FunTower (N η) S ∧ Unfilled (N η) (N η) S) :
    Unfilled W W' S := by
  intro r hr hri
  obtain ⟨Y, hY, hm, hTr, -⟩ := hX.exists_consistent hr hri
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  have hP := hX.P_mem
  have hR := hX.R_mem
  have ho := isOrdinal_aleph1In (M := W)
  have w (k : ℕ) : Term W (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ) × Idx) (ρ k)) := .ofDef (.var k)
  have htab : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
      (de ((ℕ × ℕ) × Idx) (ρ 2)).1 ∈ tab Y (ρ 0)) := by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p : ℕ × ℕ,
        p = (de ((ℕ × ℕ) × Idx) (ρ 2)).1 ∧ p ∈ tab Y (ρ 0)) :=
      ex_coded (.and (Term.eq (.ofDef (.var 0)) (w 3).fst) (mem_tab_def hY 0 1))
    exact h1.of_iff fun ρ _ ↦ by simp
  have hπd : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ 0) (ZFSet.pair (ρ 1) (en (de ((ℕ × ℕ) × Idx) (ρ 2)).2)) ∈ π) :=
    pi_def hT.mem 0 1 (w 2).snd
  -- the conditions which put a pair into the filler, and those which decide it
  let Q₁ (ζ c : ZFSet.{u}) : Prop := ∃ q ∈ P,
    ZFSet.pair q (ZFSet.pair ζ (en (de ((ℕ × ℕ) × Idx) c).2)) ∈ π ∧
      (de ((ℕ × ℕ) × Idx) c).1 ∈ tab Y q
  let Q (ζ c : ZFSet.{u}) : Prop := ∃ q ∈ P,
    ZFSet.pair q (ZFSet.pair ζ (en (de ((ℕ × ℕ) × Idx) c).2)) ∈ π ∧
      ((de ((ℕ × ℕ) × Idx) c).1 ∈ tab Y q ∨ ∀ q' ∈ P, ZFSet.pair q' q ∈ R →
        (de ((ℕ × ℕ) × Idx) c).1 ∉ tab Y q')
  have hQ₁ : Definable2 W Q₁ := .bex_const trans hP (.and hπd htab)
  have htab' : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
      (de ((ℕ × ℕ) × Idx) (ρ 3)).1 ∈ tab Y (ρ 0)) :=
    (htab.reindex (fun | 0 => 0 | 1 => 1 | n + 2 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
  have hno : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∀ q' ∈ P, ZFSet.pair q' (ρ 0) ∈ R →
      (de ((ℕ × ℕ) × Idx) (ρ 2)).1 ∉ tab Y q') := by zfdef [htab']
  have hQ : Definable2 W Q := .bex_const trans hP (.and hπd (.or htab hno))
  let S₀ := ZFSet.pairSep Q (aleph1In W) ZFSet.omega
  let S₁ := ZFSet.pairSep Q₁ (aleph1In W) ZFSet.omega
  have hS₀ {ζ : ZFSet.{u}} {p : ℕ × ℕ} {i : Idx} : ZFSet.pair ζ (en (p, i)) ∈ S₀ ↔
      ζ ∈ aleph1In W ∧ ∃ q ∈ P, ZFSet.pair q (ZFSet.pair ζ (en i)) ∈ π ∧ (p ∈ tab Y q ∨
        ∀ q' ∈ P, ZFSet.pair q' q ∈ R → p ∉ tab Y q') := by
    refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ ?_)
    simp only [Q, de_en, en_mem_omega, true_and]
  have hS₁ {ζ : ZFSet.{u}} {p : ℕ × ℕ} {i : Idx} : ZFSet.pair ζ (en (p, i)) ∈ S₁ ↔
      ζ ∈ aleph1In W ∧ ∃ q ∈ P, ZFSet.pair q (ZFSet.pair ζ (en i)) ∈ π ∧ p ∈ tab Y q := by
    refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ ?_)
    simp only [Q₁, de_en, en_mem_omega, true_and]
  obtain ⟨δ, hδ, hδ₀δ, hS₁N, hpre⟩ := h.exists_sealed_above hN (α := ℕ × ℕ) (S := S₀) (S₁ := S₁)
    (pairSep_mem hQ hO hω) Filling.pairSep_subset (pairSep_mem hQ₁ hO hω) Filling.pairSep_subset
    hδ₀ fun p ξ hξ i ↦ by
      obtain ⟨q, hq, h1⟩ := hT.surj ξ hξ i
      by_cases h2 : ∃ q' ∈ P, ZFSet.pair q' q ∈ R ∧ p ∈ tab Y q'
      · obtain ⟨q', hq', h3, h4⟩ := h2
        obtain ⟨ζ, hζ, k, h5⟩ := hT.total q' hq'
        exact ⟨ζ, hζ, k, hS₀.mpr ⟨hζ, q', hq', h5, .inl h4⟩,
          (hT.le_iff q hq q' hq' ξ hξ ζ hζ i k h1 h5).mp h3⟩
      · push Not at h2
        exact ⟨ξ, hξ, i, hS₀.mpr ⟨hξ, q, hq, h1, .inr h2⟩, .refl _⟩
  have ht := h.run.towerIn δ hδ
  have hεδ := h.run.idx δ hδ
  have hδs := ho.isTransitive _ hδ
  have hrange := h.run.range_eq δ hδ
  have hf := h.filterOver_trace hN hX hT hδ
  -- the table of the filler for the countable poset
  let Z : Set (Idx × (ℕ × ℕ)) := {q | ∃ ζ ∈ δ, ∃ i' : Idx,
    ZFSet.pair ζ (en (q.2, i')) ∈ S₁ ∩ ZFSet.prod δ ZFSet.omega ∧
      gcond U ζ i' = cond (stream (G δ)) q.1}
  have hZ : FilterMiller.Real (N (ε δ)) Z := h.real_parts hN hδ hS₁N
  have hZm {i : Idx} {p : ℕ × ℕ} : (i, p) ∈ Z ↔ ∃ ζ ∈ δ, ∃ i' : Idx, (∃ q ∈ P,
      ZFSet.pair q (ZFSet.pair ζ (en i')) ∈ π ∧ p ∈ tab Y q) ∧
        gcond U ζ i' = cond (stream (G δ)) i := by
    refine exists_congr fun ζ ↦ and_congr_right fun hζ ↦ exists_congr fun i' ↦
      and_congr_left fun _ ↦ ?_
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod, hS₁]
    exact ⟨fun h ↦ h.1.2, fun h ↦ ⟨⟨hδs hζ, h⟩, hζ, en_mem_omega _⟩⟩
  let T (x y : ZFSet.{u}) : Prop := ∃ i : Idx, (i, de (ℕ × ℕ) y) ∈ Z ∧
    Extends (cond (stream (G δ)) (de Idx x)) (cond (stream (G δ)) i)
  have hTd : Definable2 (N (ε δ)) T := ex_coded (.and
    (Term.mem (.prodMk (.ofDef (.var 0)) (.ofDef (.var 2))) (.const hZ))
    (ht.extends_def ht (.ofDef (.var 1)) (.ofDef (.var 0))))
  let Y' := ZFSet.pairSep T ZFSet.omega ZFSet.omega
  have hY'N : Y' ∈ N (ε δ) := pairSep_mem hTd omega_mem omega_mem
  have hY' {n : ZFSet.{u}} (hn : n ∈ (ZFSet.omega : ZFSet.{u})) {p : ℕ × ℕ} : p ∈ tab Y' n ↔
      ∃ i : Idx, (i, p) ∈ Z ∧
        Extends (cond (stream (G δ)) (de Idx n)) (cond (stream (G δ)) i) := by
    refine Filling.pair_mem_pairSep.trans ?_
    simp only [T, hn, en_mem_omega, true_and, de_en]
  have hm' : MonoTable ZFSet.omega (countRel (stream (G δ))) Y' := fun a ha b hb hab p hp ↦ by
    obtain ⟨i, h1, h2⟩ := (hY' ha).mp hp
    exact (hY' hb).mpr ⟨i, h1, (mem_countRel.mp hab).2.2.trans h2⟩
  have hTr' (p : ℕ × ℕ) : p ∈ r ↔ ∃ n ∈ trace G U W H π δ, p ∈ tab Y' n := by
    constructor
    · intro hp
      obtain ⟨q₂, hq₂, h2⟩ := (hTr p).mp hp
      have hΦ : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ζ ∈ δ, ∃ i' : Idx,
          ZFSet.pair ζ (en (p, i')) ∈ S₀ ∧ ∃ ξ ∈ aleph1In W, ∃ i : Idx,
            ZFSet.pair (ρ 0) (ZFSet.pair ξ (en i)) ∈ π ∧
              Extends (gcond U ξ i) (gcond U ζ i')) :=
        have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
            ZFSet.pair (ρ 1) (en (p, de Idx (ρ 0))) ∈ S₀) :=
          pair_en_def (pairSep_mem hQ hO hω) (.var 1) (.prodMk (.const p) (.ofDef (.var 0)))
        have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ aleph1In W, ∃ i : Idx,
            ZFSet.pair (ρ 2) (ZFSet.pair ξ (en i)) ∈ π ∧
              Extends (gcond U ξ i) (gcond U (ρ 1) (de Idx (ρ 0)))) :=
          have h3 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i : Idx,
              ZFSet.pair (ρ 3) (ZFSet.pair (ρ 0) (en i)) ∈ π ∧
                Extends (gcond U (ρ 0) i) (gcond U (ρ 2) (de Idx (ρ 1)))) :=
            ex_coded (.and (pi_def hT.mem 4 1 (.ofDef (.var 0)))
              (gcond_extends h.fam 1 3 (.ofDef (.var 0)) (.ofDef (.var 2))))
          .bex_const trans hO h3
        have h4 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i' : Idx,
            ZFSet.pair (ρ 0) (en (p, i')) ∈ S₀ ∧ ∃ ξ ∈ aleph1In W, ∃ i : Idx,
              ZFSet.pair (ρ 1) (ZFSet.pair ξ (en i)) ∈ π ∧
                Extends (gcond U ξ i) (gcond U (ρ 0) i')) := ex_coded (.and h1 h2)
        .bex_const trans (trans hO hδ) h4
      obtain ⟨q, hq, ζ, hζ, i', h3, ξ, hξ, i, h4, h5⟩ := hX.meets_dense (Φ := fun q ↦ ∃ ζ ∈ δ,
          ∃ i' : Idx, ZFSet.pair ζ (en (p, i')) ∈ S₀ ∧ ∃ ξ ∈ aleph1In W, ∃ i : Idx,
            ZFSet.pair q (ZFSet.pair ξ (en i)) ∈ π ∧ Extends (gcond U ξ i) (gcond U ζ i')) hΦ
        fun q hq ↦ by
          obtain ⟨ξ, hξ, i, h3⟩ := hT.total q hq
          obtain ⟨_, ⟨ζ, hζ, i', h4, rfl⟩, s, hs, h5, h6⟩ := hpre p _ (gcond_mem hξ i)
          obtain ⟨ξ', hξ', k, rfl⟩ := exists_gcond zero_mem_aleph1 hs
          obtain ⟨q', hq', h7⟩ := hT.surj ξ' hξ' k
          exact ⟨q', hq', (hT.le_iff q hq q' hq' ξ hξ ξ' hξ' i k h3 h7).mpr h5, ζ, hζ, i', h4,
            ξ', hξ', k, h7, h6⟩
      obtain ⟨-, q₁, hq₁, h6, h7⟩ := hS₀.mp h3
      have hqP := hX.subset q hq
      have h8 : ZFSet.pair q q₁ ∈ R :=
        (hT.le_iff q₁ hq₁ q hqP ζ (hδs hζ) ξ hξ i' i h6 h4).mpr h5
      have h9 : p ∈ tab Y q₁ := h7.resolve_right fun h7 ↦ by
        obtain ⟨s, hs, h10, h11⟩ := hX.directed q hq q₂ hq₂
        have hsP := hX.subset s hs
        exact h7 s hsP (hX.le_trans s hsP q hqP q₁ hq₁ h10 h8)
          (hm q₂ (hX.subset q₂ hq₂) s hsP h11 h2)
      obtain ⟨k, hk⟩ := exists_cond ht.sub (hrange ▸ gcond_mem hζ i')
      refine ⟨en k, ⟨en_mem_omega k, q, hq, ξ, hξ, i, h4, ?_⟩, (hY' (en_mem_omega k)).mpr
        ⟨k, hZm.mpr ⟨ζ, hζ, i', ⟨q₁, hq₁, h6, h9⟩, hk.symm⟩, ?_⟩⟩
      · rw [de_en, hk]
        exact h5
      · rw [de_en]
        exact .refl _
    · rintro ⟨n, ⟨hn, q, hq, ξ, hξ, i, h1, h2⟩, h3⟩
      obtain ⟨k, h4, h5⟩ := (hY' hn).mp h3
      obtain ⟨ζ, hζ, i', ⟨q₁, hq₁, h6, h7⟩, h8⟩ := hZm.mp h4
      refine (hTr p).mpr ⟨q, hq, hm q₁ hq₁ q (hX.subset q hq) ?_ h7⟩
      exact (hT.le_iff q₁ hq₁ q (hX.subset q hq) ζ (hδs hζ) ξ hξ i' i h6 h1).mpr
        (h8 ▸ h2.trans h5)
  obtain ⟨hS1, hS2⟩ := hS (ε δ) hεδ fun x hx ↦ mem_trans_aleph1 hεδ
    (mem_trans_aleph1 hδ hx hδ₀δ) (h.above δ hδ)
  obtain ⟨ξ, hξ, h1⟩ := (noFill_countRel ht).exists_infinite hf hS1 hS2 hY'N hm' hTr' hri
  exact ⟨ξ, aleph1In_subset_of_subset (hN.sub _ hεδ) hξ, h1⟩

end CodedRun

end TopologyByExample.TrivialAutomorphisms
