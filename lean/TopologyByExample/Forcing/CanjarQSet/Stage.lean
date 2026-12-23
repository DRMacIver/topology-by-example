/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stage
public import TopologyByExample.Forcing.CanjarQSet.Ultrafilter
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.CanjarIteration.Book

/-!
# A stage that keeps a family unbounded with labels

A condition is a finite set of natural numbers together with a member of an ultrafilter, and the
finite set is extended by elements of that member. If the ultrafilter keeps a family unbounded with
labels, then so does this poset. The poset is transferred to `ω₁`, and the properties used in the
iteration are expressed by a formula that is uniform in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- The relation `R` on `O` keeps the family unbounded with labels: for each name `D` one function
of the family is infinitely often above the relation named by `D` at the label `y`, for all labels
at which some condition forces this relation to be total. -/
@[expose] def Keep (N : Set ZFSet.{u}) (O B Z F R : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∃ ρ ∈ O, ∀ y ∈ Z, ∀ ξ ∈ O,
    (∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ n ∈ ZFSet.omega.{u}, ∃ θ ∈ O, ZFSet.pair θ η ∈ R ∧
      ∃ v ∈ ZFSet.omega.{u}, ∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
        ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ D) →
    ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧
      ∃ θ ∈ O, ∃ v ∈ ZFSet.omega.{u}, (∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
        ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ D) ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
          ∃ ζ ∈ O, ZFSet.pair ζ θ ∈ R ∧ ZFSet.pair ζ η ∈ R

/-- The properties of the preorder used at a stage: it is `σ`-centred, adds an unsplit set, and
keeps the family unbounded with labels. The set `B'` contains all pairs. -/
structure LabelledStage (N : Set ZFSet.{u}) (O B' B Z F R : ZFSet.{u}) : Prop where
  /-- The preorder is a stage for the trivial family. -/
  stage : Stage N O ZFSet.omega {∅} B' R
  /-- The family stays unbounded with labels. -/
  keep : Keep N O B Z F R

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B Z F S U : ZFSet.{u}}

/-- The set `e` enumerates the pairs of a finite set and a member of `U` in type `ω₁`, and `R` is
the order of the poset. -/
private structure Order (N : Set ZFSet.{u}) [TransitiveModel N] (S U e R : ZFSet.{u}) : Prop where
  enum : e ∈ N
  rel : R ∈ N
  sub : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)
  surj : IsSurjection (aleph1In N) (ZFSet.prod S U) e
  root : ZFSet.pair ∅ (ZFSet.pair ∅ ZFSet.omega) ∈ e
  iff : ∀ η ξ t A' s A, ZFSet.pair η (ZFSet.pair t A') ∈ e → ZFSet.pair ξ (ZFSet.pair s A) ∈ e →
    (ZFSet.pair η ξ ∈ R ↔ s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A)

private theorem Preserving.exists_order (hU : Preserving N O B Z F S U) (hch : CHIn N)
    (hS : S ∈ N) (hSc : IsCountableIn N S) (hS0 : ∅ ∈ S) : ∃ e R, Order N S U e R := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hUN := hU.mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hP := powersetIn_mem hωN
  have hUP : U ⊆ powersetIn N ZFSet.omega := fun A hA ↦
    (mem_powersetIn hωN).mpr ⟨TransitiveModel.trans hUN hA, hU.subset A hA⟩
  have hSU := prod_mem hS hUN
  have hinj : HasInjectionIn N (ZFSet.prod S U) (aleph1In N) :=
    hasInjectionIn_trans hSU (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hS hUN h1 h1
      (hasInjectionIn_trans hS hωN h1 hSc (hasInjectionIn_of_subset hωN omega_subset_aleph1In))
      (hasInjectionIn_trans hUN hP h1 (hasInjectionIn_of_subset hUN hUP)
        (hasInjectionIn_of_hasSurjectionIn hP h1 (chIn_iff_hasSurjectionIn.mp hch))))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨e, he, ⟨hef, hes⟩, he0⟩ := exists_pointed_enumeration hSU
    (ZFSet.pair_mem_prod.mpr ⟨hS0, hU.omega⟩) hinj
  let R := ZFSet.sep (fun p ↦ ∃ η ∈ aleph1In N, ∃ ξ ∈ aleph1In N, p = ZFSet.pair η ξ ∧
    ∃ t ∈ S, ∃ A' ∈ U, ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair η (ZFSet.pair t A') ∈ e ∧
      ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A)
    (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    refine sep_mem' (prod_mem h1 h1) ?_
    definable_terms
  have hO {ξ s A} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) : ξ ∈ aleph1In N ∧ s ∈ S ∧ A ∈ U := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hef.1 h)
    exact ⟨h₁, ZFSet.pair_mem_prod.mp h₂⟩
  have huniq {ξ s A t A'} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e)
      (h' : ZFSet.pair ξ (ZFSet.pair t A') ∈ e) : s = t ∧ A = A' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h')
  refine ⟨e, R, he, hR, fun _ h ↦ (ZFSet.mem_sep.mp h).1, ⟨hef, hes⟩, he0,
    fun η ξ t A' s A hη hξ ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨-, η', _, ξ', _, hp, t', _, B', _, s', _, B, _, h₁, h₂, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := huniq hη h₁
    obtain ⟨rfl, rfl⟩ := huniq hξ h₂
    exact h
  · intro h
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO hη).1, (hO hξ).1⟩, η, (hO hη).1, ξ,
      (hO hξ).1, rfl, t, (hO hη).2.1, A', (hO hη).2.2, s, (hO hξ).2.1, A, (hO hξ).2.2, hη, hξ, h⟩

section Order

variable {e R η ξ s A A' : ZFSet.{u}}

private theorem Order.get (h : Order N S U e R) (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In N) :
    ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e := by
  obtain ⟨p, hp, -⟩ := h.surj.1.2 ξ hξ
  obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (h.surj.1.1 hp)).2
  exact ⟨s, hs, A, hA, hp⟩

private theorem Order.put (h : Order N S U e R) (hs : s ∈ S) (hA : A ∈ U) :
    ∃ ξ ∈ aleph1In N, ZFSet.pair ξ (ZFSet.pair s A) ∈ e :=
  h.surj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩)

private theorem Order.same (h : Order N S U e R) (hη : ZFSet.pair η (ZFSet.pair s A') ∈ e)
    (hξ : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) (hA : A' ⊆ A) : ZFSet.pair η ξ ∈ R :=
  (h.iff _ _ _ _ _ _ hη hξ).mpr ⟨fun _ h ↦ h, fun _ h ↦ .inl h, hA⟩

private theorem Order.refl (h : Order N S U e R) (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In N) :
    ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨s, hs, A, hA, hξ⟩ := h.get ξ hξ
  exact h.same hξ hξ fun _ h ↦ h

private theorem Order.trans (h : Order N S U e R) : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
    ∀ ζ ∈ aleph1In N, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  intro ξ hξ η hη ζ hζ h1 h2
  obtain ⟨s, hs, A, hA, hs'⟩ := h.get ξ hξ
  obtain ⟨t, ht, A', hA', ht'⟩ := h.get η hη
  obtain ⟨w, hw, A'', hA'', hw'⟩ := h.get ζ hζ
  obtain ⟨h₁, h₂, h₃⟩ := (h.iff _ _ _ _ _ _ hs' ht').mp h1
  obtain ⟨h₄, h₅, h₆⟩ := (h.iff _ _ _ _ _ _ ht' hw').mp h2
  exact (h.iff _ _ _ _ _ _ hs' hw').mpr ⟨h₄.trans h₁, fun k hk ↦
    (h₂ k hk).elim (h₅ k) fun h ↦ .inr (h₆ h), h₃.trans h₆⟩

end Order

omit [TransitiveModel N] in
private theorem finite_union (hSf : ∀ t, t ∈ S ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t})
    {s t : ZFSet.{u}} (hs : s ∈ S) (ht : t ∈ S) : s ∪ t ∈ S := by
  obtain ⟨hs, hs'⟩ := (hSf s).mp hs
  obtain ⟨ht, ht'⟩ := (hSf t).mp ht
  exact (hSf _).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hs ·) (ht ·),
    (hs'.union ht').subset fun x hx ↦ ZFSet.mem_union.mp hx⟩

private theorem Preserving.keep_order (hU : Preserving N (aleph1In N) B Z F S U)
    {e R : ZFSet.{u}} (h : Order N S U e R) (hinc : Increasing (aleph1In N) B) (hB : B ∈ N)
    (hZ : Z ∈ N) (hF : F ∈ N) (hS : S ∈ N) (hSc : IsCountableIn N S)
    (hSf : ∀ t, t ∈ S ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t}) :
    Keep N (aleph1In N) B Z F R := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hUN := hU.mem
  have he := h.enum
  have hef := h.surj.1
  have hR := h.rel
  have hget := h.get
  have hput {s : ZFSet.{u}} (hs : s ∈ S) {A : ZFSet.{u}} (hA : A ∈ U) := h.put hs hA
  have hRiff {η ξ t A' s A : ZFSet.{u}} := h.iff η ξ t A' s A
  have hsame {η ξ s A' A : ZFSet.{u}} := h.same (η := η) (ξ := ξ) (s := s) (A' := A') (A := A)
  have hrefl := h.refl
  have htrans := h.trans
  have hsubI {A A' : ZFSet.{u}} : A ∩ A' ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hsubI' {A A' : ZFSet.{u}} : A ∩ A' ⊆ A' := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hSun {s t : ZFSet.{u}} (hs : s ∈ S) (ht : t ∈ S) := finite_union hSf hs ht
  intro D hD
  -- the relation determined by the conditions with stem `b ∪ t`
  let P (b y t n v : ZFSet.{u}) : Prop := ∃ V ∈ F, (∀ k ∈ V, k ∉ y) ∧
    ∃ θ ∈ aleph1In N, ∃ A' ∈ U, ZFSet.pair θ (ZFSet.pair (b ∪ t) A') ∈ e ∧
      ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v V)) ∈ D
  obtain ⟨ρ, hρ, hρs⟩ := exists_countable_bound hS hSc (R := fun b ρ ↦ ∀ y ∈ Z,
      (∀ A ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ S, t ⊆ A ∧
        ∃ v ∈ ZFSet.omega.{u}, P b y t n v) →
      ∀ A ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ S, t ⊆ A ∧
        ∃ v ∈ ZFSet.omega.{u}, P b y t n v ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B) (by
      unfold Definable2 P
      definable_terms) fun b hb ↦ by
    have hbN := TransitiveModel.trans hS hb
    let C := ZFSet.sep (fun x ↦ ∃ t ∈ S, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ V ∈ F,
      x = ZFSet.pair t (ZFSet.pair n (ZFSet.pair v V)) ∧ ∃ θ ∈ aleph1In N, ∃ A' ∈ U,
        ZFSet.pair θ (ZFSet.pair (b ∪ t) A') ∈ e ∧
          ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v V)) ∈ D)
      (ZFSet.prod S (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F)))
    have hC : C ∈ N := by
      refine sep_mem' (prod_mem hS (prod_mem hωN (prod_mem hωN hF))) ?_
      definable_terms
    have hCm {y t n v : ZFSet.{u}} (ht : t ∈ S) (hn : n ∈ ZFSet.omega.{u})
        (hv : v ∈ ZFSet.omega.{u}) : (∃ V ∈ F, (∀ k ∈ V, k ∉ y) ∧
          ZFSet.pair t (ZFSet.pair n (ZFSet.pair v V)) ∈ C) ↔ P b y t n v := by
      refine exists_congr fun V ↦ and_congr_right fun hV ↦ and_congr_right fun _ ↦
        ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr
          ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hV⟩⟩⟩, t, ht, n, hn, v, hv, V, hV, rfl, h⟩⟩
      rintro ⟨-, t', -, n', -, v', -, V', -, h, h'⟩
      obtain ⟨h2, h⟩ := ZFSet.pair_inj.mp h
      obtain ⟨h3, h⟩ := ZFSet.pair_inj.mp h
      obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h
      subst h2 h3 h4 h5
      exact h'
    obtain ⟨ρ, hρ, h⟩ := hU.keep C hC
    refine ⟨ρ, hρ, fun y hy hrow A hA m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, t, ht, htA, v, hv, hh, hBρ⟩ := h y hy (fun A hA m hm ↦ by
      obtain ⟨n, hn, hmn, t, ht, htA, v, hv, hh⟩ := hrow A hA m hm
      exact ⟨n, hn, hmn, t, ht, htA, v, hv, (hCm ht hn hv).mpr hh, trivial⟩) A hA m hm
    exact ⟨n, hn, hmn, t, ht, htA, v, hv, (hCm ht hn hv).mp hh, hBρ⟩
  refine ⟨ρ, hρ, fun y hy ξ hξ htot η hη hηξ m hm ↦ ?_⟩
  obtain ⟨b, hb, A, hA, hηe⟩ := hget η hη
  obtain ⟨σ, hσ, h⟩ := hρs b hb
  have hσ1 : σ ∈ aleph1In N := isOrdinal_aleph1In.isTransitive _ hρ hσ
  obtain ⟨k, hk, hkB⟩ := hinc σ hσ1 ρ hρ hσ
  have hmk : ∃ l ∈ ZFSet.omega.{u}, m ⊆ l ∧ k ⊆ l := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, zfNat_mem_omega (max m k), zfNat_subset_iff.mpr (le_max_left _ _),
      zfNat_subset_iff.mpr (le_max_right _ _)⟩
  obtain ⟨l, hl, hml, hkl⟩ := hmk
  obtain ⟨n, hn, hln, t, ht, htA, v, hv, ⟨V, hV, hVy, θ, hθ, A', hA', hθe, hθD⟩, hBσ⟩ :=
    h y hy (fun A₁ hA₁ m hm ↦ by
      obtain ⟨η', hη', hη'e⟩ := hput hb (hU.inter A₁ hA₁ A hA)
      obtain ⟨θ, hθ, hθη, v, hv, V, hV, hVy, hD⟩ := htot η' hη'
        (htrans η' hη' η hη ξ hξ (hsame hη'e hηe hsubI') hηξ) m hm
      obtain ⟨b', hb', A', hA', hθe⟩ := hget θ hθ
      obtain ⟨h2, h3, -⟩ := (hRiff hθe hη'e).mp hθη
      have he : b ∪ (b' \ b) = b' := by
        ext x
        rw [ZFSet.mem_union, ZFSet.mem_sdiff]
        by_cases hx : x ∈ b
        · simp [hx, h2 hx]
        · simp [hx]
      refine ⟨m, hm, fun _ h ↦ h, b' \ b, (hSf _).mpr ⟨fun x hx ↦
        ((hSf b').mp hb').1 (ZFSet.mem_sdiff.mp hx).1, ((hSf b').mp hb').2.subset fun x hx ↦
          (ZFSet.mem_sdiff.mp hx).1⟩, fun x hx ↦ ?_, v, hv, V, hV, hVy, θ, hθ, A', hA',
            he.symm ▸ hθe, hD⟩
      obtain ⟨hx, hxb⟩ := ZFSet.mem_sdiff.mp hx
      exact hsubI ((h3 x hx).resolve_left hxb)) A hA l hl
  obtain ⟨ζ, hζ, hζe⟩ := hput (hSun hb ht) (hU.inter A' hA' A hA)
  exact ⟨n, hn, hml.trans hln, θ, hθ, v, hv, ⟨V, hV, hVy, hθD⟩, hkB n hn (hkl.trans hln) v hBσ,
    ζ, hζ, hsame hζe hθe hsubI, (hRiff hζe hηe).mpr ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun x hx ↦ (ZFSet.mem_union.mp hx).imp_right (htA ·), hsubI'⟩⟩

/-- An ultrafilter that keeps the family unbounded with labels gives a stage. -/
theorem Preserving.exists_stage (hU : Preserving N (aleph1In N) B Z F S U) (hch : CHIn N)
    (hinc : Increasing (aleph1In N) B) (hB : B ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hS : S ∈ N)
    (hSc : IsCountableIn N S) (hSf : ∀ t, t ∈ S ↔ t ⊆ ZFSet.omega ∧ Set.Finite {x | x ∈ t}) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ LabelledStage N (aleph1In N)
      (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega)) B Z F R := by
  have hS0 : (∅ : ZFSet.{u}) ∈ S := (hSf ∅).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨e, R, h⟩ := hU.exists_order hch hS hSc hS0
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hUN := hU.mem
  have he := h.enum
  have hef := h.surj.1
  have hR := h.rel
  have hget := h.get
  have hput {s : ZFSet.{u}} (hs : s ∈ S) {A : ZFSet.{u}} (hA : A ∈ U) := h.put hs hA
  have hRiff {η ξ t A' s A : ZFSet.{u}} := h.iff η ξ t A' s A
  have hsame {η ξ s A' A : ZFSet.{u}} := h.same (η := η) (ξ := ξ) (s := s) (A' := A') (A := A)
  have hrefl := h.refl
  have htrans := h.trans
  have hsubI {A A' : ZFSet.{u}} : A ∩ A' ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hsubI' {A A' : ZFSet.{u}} : A ∩ A' ⊆ A' := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hO {ξ s A : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) :
      ξ ∈ aleph1In N ∧ s ∈ S ∧ A ∈ U := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hef.1 h)
    exact ⟨h₁, ZFSet.pair_mem_prod.mp h₂⟩
  have he0 := h.root
  have huniq {ξ s A t A' : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e)
      (h' : ZFSet.pair ξ (ZFSet.pair t A') ∈ e) : s = t ∧ A = A' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h')
  refine ⟨R, hR, h.sub, ⟨hrefl, ?_, htrans, ?_, ?_, ?_, ?_⟩,
    hU.keep_order h hinc hB hZ hF hS hSc hSf⟩
  · rintro ξ hξ _ - rfl
    obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
    exact (hRiff h he0).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun k hk ↦ .inr (((hSf s).mp hs).1 hk), hU.subset A hA⟩
  · obtain ⟨j, hj, hjf, hji⟩ := hSc
    refine ⟨ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ k ∈ ZFSet.omega, p = ZFSet.pair ξ k ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ ZFSet.pair s k ∈ j)
      (ZFSet.prod (aleph1In N) ZFSet.omega), ?_, fun ξ hξ ↦ ?_, fun k hk ξ hξ η hη h h' ↦ ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · obtain ⟨s, hs, A, hA, h⟩ := hget ξ hξ
      obtain ⟨k, hk, -⟩ := hjf.2 s hs
      have hkω := (ZFSet.pair_mem_prod.mp (hjf.1 hk)).2
      exact ⟨k, hkω, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hkω⟩, ξ, hξ, k, hkω, rfl,
        s, hs, A, hA, h, hk⟩⟩
    · obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨-, _, _, _, _, hp, t, ht, A', hA', htA, htk⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := hji s hs t ht _ hk hsk htk
      obtain ⟨ζ, hζ, hζe⟩ := hput hs (hU.inter A hA A' hA')
      exact ⟨ζ, hζ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hk⟩, ζ, hζ, _, hk, rfl, s, hs,
        _, hU.inter A hA A' hA', hζe, hsk⟩, hsame hζe hsA hsubI, hsame hζe htA hsubI'⟩
  · intro D hD hdense
    refine ⟨∅, h0, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨η, hη, hηξ, v, hv, hvD⟩ := hdense ξ hξ m hm
    exact ⟨m, hm, fun _ h ↦ h, η, hη, v, hv, hvD, ZFSet.pair_mem_prod.mpr
      ⟨h0, ZFSet.pair_mem_prod.mpr ⟨hm, hv⟩⟩, η, hη, hrefl η hη, hηξ⟩
  · let f := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ a ∈ ZFSet.omega, p = ZFSet.pair ξ a ∧
      ∃ s ∈ S, ∃ A ∈ U, ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ a ∈ s)
      (ZFSet.prod (aleph1In N) ZFSet.omega)
    have hf {ξ s A a} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) (ha : a ∈ ZFSet.omega) :
        ZFSet.pair ξ a ∈ f ↔ a ∈ s := by
      constructor
      · intro hp
        obtain ⟨-, _, _, _, _, hp, s, hs, A, hA, hsA, hsk⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := huniq h hsA
        exact hsk
      · exact fun he ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(hO h).1, ha⟩, ξ, (hO h).1, a,
          ha, rfl, s, (hO h).2.1, A, (hO h).2.2, h, he⟩
    refine ⟨f, ?_, ?_, ?_, ?_⟩
    · refine sep_mem' (prod_mem h1 hωN) ?_
      definable_terms
    · intro ξ hξ η hη h a ha hξa
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨t, ht, A', hA', ht'⟩ := hget η hη
      exact (hf ht' ha).mpr (((hRiff ht' hs').mp h).1 ((hf hs' ha).mp hξa))
    · intro ξ hξ n hn
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨a, ha, hna⟩ := hU.unbounded A hA n hn
      have haω := hU.subset A hA ha
      have haS : ({a} : ZFSet.{u}) ∈ S := (hSf _).mpr ⟨fun z hz ↦
        ZFSet.mem_singleton.mp hz ▸ haω, (Set.finite_singleton a).subset fun z hz ↦
          ZFSet.mem_singleton.mp hz⟩
      obtain ⟨η, hη, hηe⟩ := hput (finite_union hSf hs haS) hA
      exact ⟨η, hη, (hRiff hηe hs').mpr ⟨fun k hk ↦ ZFSet.mem_union.mpr (.inl hk), fun k hk ↦
        (ZFSet.mem_union.mp hk).imp_right fun h ↦ by rwa [ZFSet.mem_singleton.mp h],
          fun _ h ↦ h⟩, a,
          haω, hna, (hf hηe haω).mpr (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))⟩
    · intro Y hY hYω ξ hξ
      obtain ⟨s, hs, A, hA, hs'⟩ := hget ξ hξ
      obtain ⟨k, hk, hkb⟩ : ∃ k ∈ ZFSet.omega.{u}, ∀ a ∈ s, a ∈ k := by
        obtain ⟨hsω, hsf⟩ := (hSf s).mp hs
        obtain ⟨m, hm⟩ := (hsf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hsω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      -- Beyond the stem all later elements lie in the second coordinate.
      have hlate {A' η} (hη : ZFSet.pair η (ZFSet.pair s A') ∈ e) :
          ∀ ζ ∈ aleph1In N, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega, k ⊆ a →
            ZFSet.pair ζ a ∈ f → a ∈ A' := by
        intro ζ hζ hζη a ha hka haf
        obtain ⟨t, ht, A'', _, ht'⟩ := hget ζ hζ
        refine (((hRiff ht' hη).mp hζη).2.1 a ((hf ht' ha).mp haf)).resolve_left fun h ↦ ?_
        exact ZFSet.mem_irrefl _ (hka (hkb a h))
      rcases hU.dichotomy Y hY hYω with h | h
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA Y h)
        exact ⟨η, hη, hsame hηe hs' hsubI, k, hk, .inl
          fun ζ hζ hr a ha hka haf ↦ hsubI' (hlate hηe ζ hζ hr a ha hka haf)⟩
      · obtain ⟨η, hη, hηe⟩ := hput hs (hU.inter A hA _ h)
        exact ⟨η, hη, hsame hηe hs' hsubI, k, hk, .inr
          fun ζ hζ hr a ha hka haf ↦ (ZFSet.mem_sdiff.mp
            (hsubI' (hlate hηe ζ hζ hr a ha hka haf))).2⟩
  · have hQ : ({∅} : ZFSet.{u}) ∈ N := singleton_mem (empty_mem N)
    refine ⟨ZFSet.prod (aleph1In N) {∅}, prod_mem h1 hQ, fun _ _ _ _ _ s hs t ht _ _ ↦ ?_,
      fun T _ hT ξ hξ ↦ ?_⟩
    · rw [ZFSet.mem_singleton.mp hs]
      exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    · obtain ⟨t, ht, -, htT⟩ := hT ∅ (ZFSet.mem_singleton.mpr rfl)
      exact ⟨ξ, hξ, hrefl ξ hξ, t, ht, ZFSet.pair_mem_prod.mpr ⟨hξ, ht⟩, htT⟩

/-! ### The formula for a stage -/

/-- Membership of a quadruple of variables in a variable is uniform. -/
private theorem pure_quadruple (i j k l m : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ZFSet.pair (ρ k) (ρ l))) ∈ ρ m) := by
  refine (((PureDelta0.isPair (k + 1) (l + 1) 0).toPureFormula.and
    (pure_triple (i + 1) (j + 1) 0 (m + 1))).ex).of_iff fun T hT ρ hρ ↦ ?_
  refine ⟨fun ⟨w, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨ZFSet.pair (ρ k) (ρ l), ?_, rfl, h⟩⟩
  · change w = ZFSet.pair (ρ k) (ρ l) at h
    exact h ▸ h'
  have key {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ T) : b ∈ T := by
    have h₂ : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
    exact hT (hT h h₂) (by simp)
  exact key (key (hT (hρ m) h))

/-- The statement that a family is unbounded with labels. The variables are the length, the set of
natural numbers, the family, the labels and the finite sets. -/
private theorem pure_unbounded : PureFormula.{u} (fun T ρ ↦
    ∀ D ∈ T, ∃ r ∈ ρ 0, ∀ y ∈ ρ 3, (∀ n ∈ ρ 1, ∃ v ∈ ρ 1, ∃ O ∈ ρ 4, (∀ k ∈ O, ¬ k ∈ y) ∧
      ZFSet.pair n (ZFSet.pair v O) ∈ D) →
      ∀ m ∈ ρ 1, ∃ n ∈ ρ 1, m ⊆ n ∧ ∃ v ∈ ρ 1, (∃ O ∈ ρ 4, (∀ k ∈ O, ¬ k ∈ y) ∧
        ZFSet.pair n (ZFSet.pair v O) ∈ D) ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 2) := by
  pure_terms

/-- The statement that a relation keeps a family unbounded with labels. The variables are as above,
followed by the relation. -/
private theorem pure_keep : PureFormula.{u} (fun T ρ ↦
    ∀ D ∈ T, ∃ r ∈ ρ 0, ∀ y ∈ ρ 3, ∀ ξ ∈ ρ 0,
    (∀ η ∈ ρ 0, ZFSet.pair η ξ ∈ ρ 5 → ∀ n ∈ ρ 1, ∃ θ ∈ ρ 0, ZFSet.pair θ η ∈ ρ 5 ∧
      ∃ v ∈ ρ 1, ∃ U ∈ ρ 4, (∀ k ∈ U, ¬ k ∈ y) ∧
        ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ D) →
    ∀ η ∈ ρ 0, ZFSet.pair η ξ ∈ ρ 5 → ∀ m ∈ ρ 1, ∃ n ∈ ρ 1, m ⊆ n ∧
      ∃ θ ∈ ρ 0, ∃ v ∈ ρ 1, (∃ U ∈ ρ 4, (∀ k ∈ U, ¬ k ∈ y) ∧
        ZFSet.pair θ (ZFSet.pair n (ZFSet.pair v U)) ∈ D) ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 2 ∧
          ∃ ζ ∈ ρ 0, ZFSet.pair ζ θ ∈ ρ 5 ∧ ZFSet.pair ζ η ∈ ρ 5) := by
  repeat' first
    | with_reducible exact pure_quadruple _ _ _ _ _
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula

/-- The code of the parameters. -/
@[expose] noncomputable def params (B' B Z F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair ZFSet.omega (ZFSet.pair {∅} (ZFSet.pair B' (ZFSet.pair B (ZFSet.pair Z F))))

/-- There is a first-order property, uniform in the model, which says that a relation is a stage if
the family is unbounded with labels. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (T : Set ZFSet.{u}) [TransitiveModel T] (R O B' B Z F : ZFSet.{u}), B' ∈ T → B ∈ T →
      Z ∈ T → F ∈ T → (Φ T (FSBook.env R O (params B' B Z F)) ↔
        (LabelledUnbounded T O B Z F → LabelledStage T O B' B Z F R)) := by
  -- the variables are `F, Z, B, B', Q, W`, four partial codes, `R, O, p`
  have hu := pure_unbounded.{u}.reindex (fun | 0 => 11 | 1 => 5 | 2 => 2 | 3 => 1 | _ => 0)
  have hk := pure_keep.{u}.reindex (fun | 0 => 11 | 1 => 5 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10)
  have hs := pure_stage.{u}.reindex (fun | 0 => 10 | 1 => 11 | 2 => 5 | 3 => 4 | _ => 3)
  have h := ((PureDelta0.isPair 1 0 6).toPureFormula.and
    ((PureDelta0.isPair 2 6 7).toPureFormula.and ((PureDelta0.isPair 3 7 8).toPureFormula.and
      ((PureDelta0.isPair 4 8 9).toPureFormula.and ((PureDelta0.isPair 5 9 12).toPureFormula.and
        (hu.imp (hs.and hk)))))))
  refine ⟨_, h.ex.ex.ex.ex.ex.ex.ex.ex.ex.ex, fun T _ R O B' B Z F hB' hB hZ hF ↦ ?_⟩
  constructor
  · rintro ⟨c4, -, c3, -, c2, -, c1, -, W, -, Q, -, B₁', -, B₁, -, Z₁, -, F₁, -, e1, e2, e3, e4, e5,
      h⟩
    change c1 = ZFSet.pair Z₁ F₁ at e1
    change c2 = ZFSet.pair B₁ c1 at e2
    change c3 = ZFSet.pair B₁' c2 at e3
    change c4 = ZFSet.pair Q c3 at e4
    change params B' B Z F = ZFSet.pair W c4 at e5
    subst e4 e3 e2 e1
    obtain ⟨h1, e⟩ := ZFSet.pair_inj.mp e5
    obtain ⟨h2, e⟩ := ZFSet.pair_inj.mp e
    obtain ⟨h3, e⟩ := ZFSet.pair_inj.mp e
    obtain ⟨h4, e⟩ := ZFSet.pair_inj.mp e
    obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp e
    subst h1 h2 h3 h4 h5 h6
    exact fun hu ↦ ⟨(h hu).1, (h hu).2⟩
  · intro h
    have hQ : ({∅} : ZFSet.{u}) ∈ T := singleton_mem (empty_mem T)
    have h1 := pair_mem hZ hF
    have h2 := pair_mem hB h1
    have h3 := pair_mem hB' h2
    exact ⟨_, pair_mem hQ h3, _, h3, _, h2, _, h1, _, omega_mem, _, hQ, B', hB', B, hB, Z, hZ, F,
      hF, rfl, rfl, rfl, rfl, rfl, fun hu ↦ ⟨(h hu).stage, (h hu).keep⟩⟩

end TopologyByExample.Forcing.CanjarQSet
