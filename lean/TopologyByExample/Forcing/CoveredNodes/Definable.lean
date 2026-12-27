/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.Iteration.UniformForces
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.ProperTreeAxiom.Names

/-!
# Definability of the property of centred families

Let `Ψ` be a first-order property and let `c` be a member of a countable transitive model `M`.
Consider the class of all generic extensions of `M` by posets of `M` which have the same `ω₁` and
satisfy `Ψ` at `ω₁` and `c`. We show that the posets of `M` which have the property `HasCentred` for
this class form a definable class of `M`. The definition says that for each uncountable family some
condition of some poset forces that there is a subfamily as required.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski ZFFormula

/-- The model `N` is a generic extension of `M` with the same `ω₁` which satisfies `Ψ`. The first
variable of `Ψ` is `ω₁`, and all others are `c`. -/
@[expose] def GroundClass (M : CTM.{u}) (Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (c : ZFSet.{u}) (N : CTM.{u}) : Prop :=
  ∃ (Q : ForcingPoset M.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H), N = M.extend Q hH ∧
    aleph1In N.carrier = aleph1In M.carrier ∧
      Ψ N.carrier (envCons (aleph1In M.carrier) fun _ ↦ c)

variable {M : CTM.{u}} {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {c : ZFSet.{u}}

/-- Models of the class are extensions with the same `ω₁`. -/
theorem GroundClass.subset {N : CTM.{u}} (h : GroundClass M Ψ c N) : M.carrier ⊆ N.carrier := by
  obtain ⟨Q, H, hH, rfl, -⟩ := h
  exact subset_genericExtension Q hH.one_mem

/-- The models of the class have the same `ω₁`. -/
theorem GroundClass.aleph1_eq {N : CTM.{u}} (h : GroundClass M Ψ c N) :
    aleph1In N.carrier = aleph1In M.carrier := by
  obtain ⟨-, -, -, -, h, -⟩ := h
  exact h

/-- The class has a member if the ground model has the property. -/
theorem GroundClass.exists_self (h : Ψ M.carrier (envCons (aleph1In M.carrier) fun _ ↦ c)) :
    ∃ N, GroundClass M Ψ c N ∧ N.carrier = M.carrier := by
  obtain ⟨Q, hQ, -⟩ := exists_trivial_poset M
  obtain ⟨H, hH, -⟩ := exists_generic M Q Q.one_mem_P
  have he := extend_eq_of_trivial M Q hQ hH
  exact ⟨_, ⟨Q, H, hH, rfl, by simp only [he], by rwa [he]⟩, he⟩

/-- All parameters of the statement in one set. -/
private noncomputable def tuple (f I P le o w Φ c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair f (ZFSet.pair I (ZFSet.pair P (ZFSet.pair le (ZFSet.pair o (ZFSet.pair w
    (ZFSet.pair Φ c))))))

/-- The statement about the extension: there is an uncountable subfamily whose finite subsets have
lower bounds, the ordinal `o` is not countable, and `Ψ` holds. -/
private def Holds' (Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (f I P le o w Φ c : ZFSet.{u}) : Prop :=
  (∃ J ∈ T, J ⊆ I ∧ (∀ γ ∈ o, ∃ ξ ∈ J, γ ∈ ξ) ∧ ∀ a ∈ Φ, a ⊆ J →
    ∃ p ∈ P, ∀ i ∈ a, ∃ y ∈ P, ZFSet.pair i y ∈ f ∧ ZFSet.pair p y ∈ le) ∧
  ¬ HasInjectionIn T o w ∧ Ψ T (envCons o fun _ ↦ c)

private theorem exists_formula' (hΨ : PureFormula Ψ) : ∃ φ : ZFFormula, ∀ T : Set ZFSet.{u},
    IsTransitiveClass T → ∀ f I P le o w Φ c, tuple f I P le o w Φ c ∈ T →
      (Realize T φ (fun _ ↦ tuple f I P le o w Φ c) ↔ Holds' Ψ T f I P le o w Φ c) := by
  -- the variables are `c, Φ, _, w, _, o, _, le, _, P, _, I, _, f`
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 12 ∧ (∀ γ ∈ ρ 6, ∃ ξ ∈ ρ 0, γ ∈ ξ) ∧
      ∀ a ∈ ρ 2, a ⊆ ρ 0 → ∃ p ∈ ρ 10, ∀ i ∈ a, ∃ y ∈ ρ 10,
        ZFSet.pair i y ∈ ρ 14 ∧ ZFSet.pair p y ∈ ρ 8 :=
    (PureDelta0.subset 0 12).and (((PureDelta0.bex 1 (PureDelta0.mem 1 0)).ball 6).and
      (.ball 2 ((PureDelta0.subset 0 1).imp (.bex 11 (.ball 1 (.bex 13
        ((PureDelta0.pair_mem 1 0 18).and (PureDelta0.pair_mem 2 0 12))))))))
  have h2 := ((PureFormula.ex h1.toPureFormula).and ((PureFormula.hasInjectionIn 5 3).not.and
    (hΨ.reindex (fun | 0 => 5 | _ => 0))))
  obtain ⟨φ, hφ⟩ := PureFormula.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0
    (.bex_pair 0 (.bex_pair 0 h2))))))
  refine ⟨φ, fun T hT f I P le o w Φ c ht ↦ (hφ T hT _ fun _ ↦ ht).trans ?_⟩
  have he (ρ : ℕ → ZFSet.{u}) (h5 : ρ 5 = o) (h0 : ρ 0 = c) :
      (ρ ∘ fun | 0 => 5 | _ => 0 : ℕ → ZFSet.{u}) = envCons o fun _ ↦ c := by
    funext i
    cases i
    exacts [h5, h0]
  constructor
  · rintro ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, _, _, h6, _, _, h7, h, h', hc⟩
    obtain ⟨rfl, e1⟩ := ZFSet.pair_inj.mp (show ZFSet.pair _ _ = _ from h1)
    obtain ⟨rfl, e2⟩ := ZFSet.pair_inj.mp (e1.trans h2)
    obtain ⟨rfl, e3⟩ := ZFSet.pair_inj.mp (e2.trans h3)
    obtain ⟨rfl, e4⟩ := ZFSet.pair_inj.mp (e3.trans h4)
    obtain ⟨rfl, e5⟩ := ZFSet.pair_inj.mp (e4.trans h5)
    obtain ⟨rfl, e6⟩ := ZFSet.pair_inj.mp (e5.trans h6)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e6.trans h7)
    rw [he _ rfl rfl] at hc
    exact ⟨h, h', hc⟩
  · rintro ⟨h, h', hc⟩
    refine ⟨f, _, rfl, I, _, rfl, P, _, rfl, le, _, rfl, o, _, rfl, w, _, rfl, Φ, c, rfl, h, h', ?_⟩
    rwa [he _ rfl rfl]

private theorem aleph1_eq_iff {N : CTM.{u}} (h : M.carrier ⊆ N.carrier) :
    aleph1In N.carrier = aleph1In M.carrier ↔
      ¬ HasInjectionIn N.carrier (aleph1In M.carrier) ZFSet.omega := by
  constructor
  · intro he
    rw [← he]
    exact not_isCountableIn_aleph1In
  · intro hn
    refine (eq_aleph1In_of_char (h aleph1In_mem) isOrdinal_aleph1In hn fun α hα ↦ ?_).symm
    obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hα
    exact ⟨e, h he, hi⟩

/-- **Definability.** The posets which have the property of centred families for the class form a
definable class of the ground model. -/
theorem exists_definable_hasCentred (M : CTM.{u}) (hΨ : PureFormula Ψ) (hc : c ∈ M.carrier) :
    ∃ Ch : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M.carrier Ch ∧
      ∀ P : ForcingPoset M.carrier, Ch P.P P.le ↔ HasCentred M (GroundClass M Ψ c) P := by
  obtain ⟨φ, hφ⟩ := exists_formula' hΨ
  have hO := aleph1In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hΦ := finSets_mem (N := M.carrier)
  let F (A L Q l o q f I : ZFSet.{u}) : Prop := ∃ τ ∈ M.carrier, (∃ g ∈ M.carrier,
    IsCheckApprox o g ∧ tuple f I A L (aleph1In M.carrier) ZFSet.omega (finSets M.carrier) c ∈
      dom g ∧ ZFSet.pair (tuple f I A L (aleph1In M.carrier) ZFSet.omega (finSets M.carrier) c) τ ∈
        g) ∧ UniformForces M.carrier Q l φ q fun _ ↦ τ
  let Ch (A L : ZFSet.{u}) : Prop := ∀ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) A f →
    ∀ I ∈ M.carrier, I ⊆ aleph1In M.carrier → (∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ I, γ ∈ ξ) →
      ∃ Q ∈ M.carrier, ∃ l ∈ M.carrier, ∃ o ∈ M.carrier, IsRawForcingPoset Q l o ∧
        ∃ q ∈ Q, F A L Q l o q f I
  have h1 : Definable3 M.carrier IsRawForcingPoset :=
    (pureDelta0_isRawForcingPoset 0 1 2).toDefinablePred
  have h2 : Definable3 M.carrier fun o x τ ↦ ∃ g ∈ M.carrier, IsCheckApprox o g ∧ x ∈ dom g ∧
      ZFSet.pair x τ ∈ g := pureFormula_isCheck.toDefinablePred
  have h3 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦
      UniformForces M.carrier (ρ 4) (ρ 3) φ (ρ 1) fun _ ↦ ρ 0 :=
    DefinablePred.uniformForces φ 4 3 1 fun _ ↦ 0
  refine ⟨Ch, ?_, fun P ↦ ?_⟩
  · unfold Ch F tuple
    zfdef [h1, h2]
    exact h3
  · refine forall₂_congr fun f hf ↦ forall_congr' fun hff ↦ forall₂_congr fun I hI ↦
      forall₂_congr fun hIO hIu ↦ ?_
    have ht : tuple f I P.P P.le (aleph1In M.carrier) ZFSet.omega (finSets M.carrier) c ∈
        M.carrier := pair_mem hf (pair_mem hI (pair_mem P.P_mem (pair_mem P.le_mem (pair_mem hO
          (pair_mem hw (pair_mem hΦ hc))))))
    generalize htt : tuple f I P.P P.le (aleph1In M.carrier) ZFSet.omega (finSets M.carrier) c = t
      at ht
    -- the statement in an extension
    have key (Q : ForcingPoset M.carrier) (H : Set ZFSet.{u}) (hH : IsGeneric Q H) :
        (∃ q ∈ H, UniformForces M.carrier Q.P Q.le φ q fun _ ↦ check Q.one t) ↔
          (aleph1In (M.extend Q hH).carrier = aleph1In M.carrier ∧
            Ψ (M.extend Q hH).carrier (envCons (aleph1In M.carrier) fun _ ↦ c)) ∧
          ∃ J ∈ (M.extend Q hH).carrier, J ⊆ I ∧ IsCofinalAleph1In (M.extend Q hH).carrier J ∧
            ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) → ∃ p ∈ P.P, ∀ i ∈ F,
              P.Le p (apply f i) := by
      have hs : M.carrier ⊆ (M.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
      have hcm : check Q.one t ∈ M.carrier := check_mem Q.one_mem ht
      have h := truth_lemma hH φ (ρ := fun _ ↦ check Q.one t) (fun _ ↦ hcm)
        fun _ ↦ isName_check Q.one_mem_P t
      have hv : val H ∘ (fun _ : ℕ ↦ check Q.one t) = fun _ ↦ t :=
        funext fun _ ↦ val_check hH.one_mem t
      rw [hv] at h
      have h' := hφ (M.extend Q hH).carrier (trans (M := (M.extend Q hH).carrier)) f I P.P P.le
        (aleph1In M.carrier) ZFSet.omega (finSets M.carrier) c (htt ▸ hs ht)
      rw [htt] at h'
      refine ((exists_congr fun q ↦ and_congr_right fun hq ↦ uniformForces_iff_forces Q φ
        (trans Q.P_mem (hH.subset hq)) fun _ ↦ hcm).trans (h.symm.trans h')).trans ?_
      unfold Holds'
      rw [← aleph1_eq_iff hs, and_comm]
      refine and_congr_right fun ⟨h1, _⟩ ↦ exists_congr fun J ↦ and_congr_right fun _ ↦
        and_congr_right fun hJI ↦ ?_
      unfold IsCofinalAleph1In
      rw [h1]
      refine and_congr_right fun _ ↦ ⟨fun h F hF ↦ ?_, fun h a ha haJ ↦ ?_⟩
      · obtain ⟨a, ha, haF⟩ := CccPrecaliber.exists_finite_mem hO F fun i hi ↦ hIO (hJI (hF i hi))
        obtain ⟨p, hp, h⟩ := h a ha fun i hi ↦ hF i ((haF i).mp hi)
        refine ⟨p, hp, fun i hi ↦ ?_⟩
        obtain ⟨y, -, hy, hpy⟩ := h i ((haF i).mpr hi)
        rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hy]
      · obtain ⟨haO, haf⟩ := mem_finSets.mp ha
        obtain ⟨p, hp, h⟩ := h haf.toFinset fun i hi ↦ haJ (haf.mem_toFinset.mp hi)
        exact ⟨p, hp, fun i hi ↦ ⟨_, apply_mem_codomain hff (haO hi),
          pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ haO hi),
            h i (haf.mem_toFinset.mpr hi)⟩⟩
    constructor
    · rintro ⟨A, hA, l, hl, o, ho, hr, q, hq, τ, -, hτ, hF⟩
      let Q := mkForcingPosetOfRaw hA hl ho hr
      rw [htt] at hτ
      obtain rfl := (exists_isCheck_iff ho ht).mp hτ
      obtain ⟨H, hH, hqH⟩ := exists_generic M Q hq
      obtain ⟨⟨h1, h2⟩, h3⟩ := (key Q H hH).mp ⟨q, hqH, hF⟩
      exact ⟨_, ⟨Q, H, hH, rfl, h1, h2⟩, h3⟩
    · rintro ⟨N, ⟨Q, H, hH, rfl, h1, h2⟩, h3⟩
      obtain ⟨q, hqH, hF⟩ := (key Q H hH).mpr ⟨⟨h1, h2⟩, h3⟩
      refine ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, Q.one_mem, ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
        fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩, q, hH.subset hqH, _,
          check_mem Q.one_mem ht, ?_, hF⟩
      rw [htt]
      exact (exists_isCheck_iff Q.one_mem ht).mpr rfl

assert_standard_axioms exists_definable_hasCentred

end TopologyByExample.Forcing.PnRows
