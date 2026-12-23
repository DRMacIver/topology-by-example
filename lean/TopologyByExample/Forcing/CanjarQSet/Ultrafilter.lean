/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Promise
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.CanjarIteration.Ultrafilter

/-!
# An ultrafilter that keeps a family unbounded with labels

Under the continuum hypothesis enumerate the codes in type `ω₁`. At step `γ` add as many as
possible of the requirements that the relation with index `γ` and label `y` is met, without a bound
on the values, and then replace them by one promise for all these labels. The result is a consistent
set of requirements. The sets that meet its requirements contain a free ultrafilter, which belongs
to the model because the enumeration contains the codes for the statements that a set is met.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

/-- The set `A` contains finite sets which the code `D` relates, at the label `y`, to pairs `(n, v)`
beyond `m` with the property `P`. -/
@[expose] def Shoots (S F D y m A : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ S, t ⊆ A ∧ ∃ v ∈ ZFSet.omega.{u},
    (∃ O ∈ F, (∀ k ∈ O, k ∉ y) ∧ ZFSet.pair t (ZFSet.pair n (ZFSet.pair v O)) ∈ D) ∧ P n v

/-- A free ultrafilter on `ω` in the model such that for each code one function of the family
bounds, infinitely often, the values of all positive relations of the code. -/
structure Preserving (N : Set ZFSet.{u}) (O B Z F S U : ZFSet.{u}) : Prop where
  /-- The ultrafilter belongs to the model. -/
  mem : U ∈ N
  /-- Its members are sets of natural numbers. -/
  subset : ∀ A ∈ U, A ⊆ ZFSet.omega
  /-- The whole set is a member. -/
  omega : ZFSet.omega ∈ U
  /-- It is closed under intersections. -/
  inter : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U
  /-- It decides every set of the model. -/
  dichotomy : ∀ A ∈ N, A ⊆ ZFSet.omega → A ∈ U ∨ ZFSet.omega \ A ∈ U
  /-- Its members are unbounded. -/
  unbounded : ∀ A ∈ U, ∀ m ∈ ZFSet.omega, ∃ k ∈ A, m ⊆ k
  /-- For each code one function of the family works for all labels. -/
  keep : ∀ D ∈ N, ∃ ρ ∈ O, ∀ y ∈ Z,
    (∀ A ∈ U, ∀ m ∈ ZFSet.omega.{u}, Shoots S F D y m A fun _ _ ↦ True) →
      ∀ A ∈ U, ∀ m ∈ ZFSet.omega.{u}, Shoots S F D y m A
        fun n v ↦ ZFSet.pair ρ (ZFSet.pair n v) ∈ B

namespace Frame

variable {d : Frame.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] {A Φ Ψ γ : ZFSet.{u}}

/-- The set of all requirements. -/
private noncomputable def reqs (d : Frame.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod d.O d.Z) (insert d.O d.O)

private theorem mem_reqs {γ y o : ZFSet.{u}} : ZFSet.pair (ZFSet.pair γ y) o ∈ reqs d ↔
    (γ ∈ d.O ∧ y ∈ d.Z) ∧ o ∈ insert d.O d.O := by
  rw [reqs, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]

private theorem reqs_mem (hd : d.In N) : reqs d ∈ N :=
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  prod_mem (prod_mem hO hd.Z) (insert_mem hO hO)

/-! ### Comparison with promises without labels -/

private noncomputable def index (d : Frame.{u}) : ZFSet.{u} :=
  ZFSet.prod d.O d.Z ∪ insert d.O d.O

private noncomputable def ext (d : Frame.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ s t k, p = ZFSet.pair s (ZFSet.pair t k) ∧ k ∈ t)
    (ZFSet.prod d.S (ZFSet.prod d.S ZFSet.omega))

private noncomputable def caps (d : Frame.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ o n v, p = ZFSet.pair o (ZFSet.pair n v) ∧ d.Cap o n v)
    (ZFSet.prod (insert d.O d.O) (ZFSet.prod ZFSet.omega ZFSet.omega))

private noncomputable def rels (d : Frame.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ γ y t n v, p = ZFSet.pair (ZFSet.pair γ y) (ZFSet.pair t (ZFSet.pair n v)) ∧
    d.Rel γ y t n v) (ZFSet.prod (ZFSet.prod d.O d.Z) (ZFSet.prod d.S
      (ZFSet.prod ZFSet.omega ZFSet.omega)))

private theorem keeps_iff (hd : d.In N) {γ y o s m : ZFSet.{u}} (hγ : γ ∈ d.O) (hy : y ∈ d.Z)
    (ho : o ∈ insert d.O d.O) (hs : s ∈ d.S) :
    Keeps d.S (ZFSet.prod d.S d.S) (ext d) (caps d) (rels d) (ZFSet.pair γ y) o s m A ↔
      d.Meets γ y o m A := by
  refine exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
    and_congr_right fun ht ↦ and_congr ?_ (exists_congr fun v ↦ and_congr_right fun hv ↦
      and_congr ?_ ?_)
  · constructor
    · intro h k hk
      have hkω := ((hd.finite t).mp ht).1 hk
      exact h.2 k hkω (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr
        ⟨ht, hkω⟩⟩, s, t, k, rfl, hk⟩)
    · refine fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, fun k _ hk ↦ h ?_⟩
      obtain ⟨-, s', t', k', he, hk⟩ := ZFSet.mem_sep.mp hk
      obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hk
  · refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hγ, hy⟩, ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩⟩, _, _, _, _, _,
        rfl, h⟩⟩
    rintro ⟨-, γ', y', t', n', v', he, h⟩
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h3, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp he
    subst h1 h2 h3 h4 h5
    exact h
  · refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ho,
      ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, _, _, _, rfl, h⟩⟩
    rintro ⟨-, o', n', v', he, h⟩
    obtain ⟨h1, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp he
    subst h1 h2 h3
    exact h

private theorem empty_mem_finite (hd : d.In N) : ∅ ∈ d.S :=
  (hd.finite ∅).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

private theorem fails_iff (hd : d.In N) (hΦ : Φ ⊆ reqs d) :
    CanjarIteration.Fails (index d) d.S (ZFSet.prod d.S d.S) (ext d) (caps d) (rels d) Φ A ↔
      d.Fails Φ A := by
  refine or_congr_right ⟨?_, ?_⟩
  · rintro ⟨α, -, o, -, hα, s, hs, m, hm, h⟩
    obtain ⟨α', hα', o', ho, he⟩ := ZFSet.mem_prod.mp (hΦ hα)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨γ, hγ, y, hy, rfl⟩ := ZFSet.mem_prod.mp hα'
    exact ⟨γ, hγ, y, hy, o, ho, hα, m, hm, fun hk ↦ h ((keeps_iff hd hγ hy ho hs).mpr hk)⟩
  · rintro ⟨γ, hγ, y, hy, o, ho, hΦo, m, hm, h⟩
    exact ⟨_, ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩)), o,
      ZFSet.mem_union.mpr (.inr ho), hΦo, ∅, empty_mem_finite hd, m, hm, fun hk ↦
        h ((keeps_iff hd hγ hy ho (empty_mem_finite hd)).mp hk)⟩

private theorem consistent_iff (hd : d.In N) (hΦ : Φ ⊆ reqs d) :
    CanjarIteration.Consistent N (index d) d.S (ZFSet.prod d.S d.S) (ext d) (caps d) (rels d) Φ ↔
      d.Consistent N Φ := by
  unfold CanjarIteration.Consistent Consistent
  simp only [fails_iff hd hΦ]

/-! ### Consistent sets of requirements -/

private theorem consistent_empty (hd : d.In N) : d.Consistent N ∅ :=
  (consistent_iff hd fun _ h ↦ (ZFSet.notMem_empty _ h).elim).mp
    CanjarIteration.consistent_empty

omit [TransitiveModel N] in
private theorem Consistent.anti (h : d.Consistent N Ψ) (hΦ : Φ ⊆ Ψ) : d.Consistent N Φ :=
  h.imp fun _ _ _ _ o ho h ↦ ⟨o, ho, hΦ h, .inl rfl⟩

/-- Consistency has finite character. -/
private theorem Consistent.of_finite (h : ∀ Δ : Set ZFSet.{u}, Δ.Finite → (∀ e ∈ Δ, e ∈ Φ) →
    ∃ Ψ, d.Consistent N Ψ ∧ ∀ e ∈ Δ, e ∈ Ψ) : d.Consistent N Φ := by
  intro k hk g hg hgf
  by_contra! hno
  have hkf : Set.Finite {x | x ∈ k} := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ((Finset.range k).finite_toSet.image zfNat.{u}).subset fun x hx ↦ ?_
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hx)
    exact ⟨i, by simpa using zfNat_mem_iff.mp hx, rfl⟩
  have hD : ∀ j ∈ k, ∃ Δ : Set ZFSet.{u}, Δ.Finite ∧ (∀ e ∈ Δ, e ∈ Φ) ∧ ∀ Ψ, (∀ e ∈ Δ, e ∈ Ψ) →
      d.Fails Ψ (ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ g) ZFSet.omega) := by
    intro j hj
    rcases hno j hj _ (fibre_mem hg (trans (trans omega_mem hk) hj)) ZFSet.sep_subset
      (fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)) with hb |
        ⟨γ, hγ, y, hy, o, ho, he, hm⟩
    · exact ⟨∅, Set.finite_empty, fun _ h ↦ h.elim, fun _ _ ↦ .inl hb⟩
    · exact ⟨{ZFSet.pair (ZFSet.pair γ y) o}, Set.finite_singleton _, fun e h ↦ h ▸ he,
        fun Ψ hΨ ↦ .inr ⟨γ, hγ, y, hy, o, ho, hΨ _ rfl, hm⟩⟩
  choose! Δ hΔ hΔΦ hΔf using hD
  obtain ⟨Ψ, hΨ, hs⟩ := h (⋃ j ∈ {x | x ∈ k}, Δ j) (hkf.biUnion fun j hj ↦ hΔ j hj) fun e he ↦ by
    obtain ⟨j, hj, he⟩ := Set.mem_iUnion₂.mp he
    exact hΔΦ j hj e he
  obtain ⟨j, hj, A, -, hAω, hA, hf⟩ := hΨ k hk g hg hgf
  exact hf ((hΔf j hj Ψ fun e he ↦ hs e (Set.mem_iUnion₂.mpr ⟨j, hj, he⟩)).anti fun x hx ↦
    ZFSet.mem_sep.mpr ⟨hAω hx, (hA x (hAω hx)).mp hx⟩)

/-- The union of a chain of consistent sets is consistent. -/
private theorem Consistent.of_chain {Φ₀ : ZFSet.{u}} (h0 : d.Consistent N Φ₀) {I : Set ZFSet.{u}}
    {G : ZFSet.{u} → ZFSet.{u}} (hG : ∀ i ∈ I, d.Consistent N (G i))
    (hc : ∀ i ∈ I, ∀ j ∈ I, G i ⊆ G j ∨ G j ⊆ G i) (hG0 : ∀ i ∈ I, Φ₀ ⊆ G i)
    (hΦ : ∀ e ∈ Φ, e ∈ Φ₀ ∨ ∃ i ∈ I, e ∈ G i) : d.Consistent N Φ := by
  refine .of_finite fun Δ hΔ hs ↦ ?_
  suffices h : (∀ e ∈ Δ, e ∈ Φ₀) ∨ ∃ i ∈ I, ∀ e ∈ Δ, e ∈ G i by
    obtain h | ⟨i, hi, h⟩ := h
    · exact ⟨Φ₀, h0, h⟩
    · exact ⟨G i, hG i hi, h⟩
  induction Δ, hΔ using Set.Finite.induction_on with
  | empty => exact .inl fun _ h ↦ h.elim
  | @insert a Δ _ _ ih =>
    have ih := ih fun e he ↦ hs e (Set.mem_insert_of_mem _ he)
    rcases hΦ a (hs a (Set.mem_insert _ _)) with ha | ⟨j, hj, ha⟩
    · refine ih.imp (fun h e he ↦ ?_) fun ⟨i, hi, h⟩ ↦ ⟨i, hi, fun e he ↦ ?_⟩
      · exact he.elim (· ▸ ha) (h e)
      · exact he.elim (· ▸ hG0 i hi ha) (h e)
    · refine .inr ?_
      obtain h | ⟨i, hi, h⟩ := ih
      · exact ⟨j, hj, fun e he ↦ he.elim (· ▸ ha) fun he ↦ hG0 j hj (h e he)⟩
      · rcases hc i hi j hj with hij | hij
        · exact ⟨j, hj, fun e he ↦ he.elim (· ▸ ha) fun he ↦ hij (h e he)⟩
        · exact ⟨i, hi, fun e he ↦ he.elim (· ▸ hij ha) (h e)⟩

/-- A consistent set of requirements can be extended by as many as possible of the requirements
without bounds that have index `γ`. -/
private theorem exists_maximal (hd : d.In N) (hs : HasSurjectionIn N (aleph1In N) d.Z)
    (hΦ : Φ ∈ N) (hΦX : Φ ⊆ reqs d) (hγ : γ ∈ d.O) (hc : d.Consistent N Φ) :
    ∃ Ψ ∈ N, Φ ⊆ Ψ ∧ Ψ ⊆ reqs d ∧ d.Consistent N Ψ ∧
      (∀ e ∈ Ψ, e ∈ Φ ∨ ∃ y ∈ d.Z, e = ZFSet.pair (ZFSet.pair γ y) d.O) ∧
      ∀ y ∈ d.Z, ZFSet.pair (ZFSet.pair γ y) d.O ∈ Ψ ∨
        ¬ d.Consistent N (insert (ZFSet.pair (ZFSet.pair γ y) d.O) Ψ) := by
  obtain ⟨s, hs, hsf, hss⟩ := hs
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hB, hZ, hF, hS, hC⟩ := And.intro hd.B (And.intro hd.Z (And.intro hd.F
    (And.intro hd.S hd.C)))
  have hX := reqs_mem hd
  have hPX := powersetIn_mem hX
  have hγN := trans hO hγ
  have h2 : zfNat.{u} 2 ∈ N := trans hω (zfNat_mem_omega 2)
  have h1' : zfNat.{u} 1 ∈ N := trans hω (zfNat_mem_omega 1)
  have h01 : zfNat.{u} 1 ≠ ∅ := fun h ↦
    one_ne_zero (zfNat_injective (h : zfNat 1 = zfNat 0))
  let φ (β e : ZFSet.{u}) : Prop := ∃ y ∈ d.Z, ZFSet.pair β y ∈ s ∧
    e = ZFSet.pair (ZFSet.pair γ y) d.O
  let Q (α r : ZFSet.{u}) : Prop := ∃ Ψ ∈ powersetIn N (reqs d), d.Consistent N Ψ ∧
    ∀ e ∈ reqs d, e ∈ Ψ ↔ e ∈ Φ ∨ φ α e ∨ ∃ β ∈ α, ZFSet.pair β (zfNat 1) ∈ r ∧ φ β e
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (B := zfNat 2)
    (R := fun α r b ↦ (b = zfNat 1 ∧ Q α r) ∨ (b = ∅ ∧ ¬ Q α r)) h1 isOrdinal_aleph1In h2
    (zfNat_mem_iff.mpr zero_lt_two) (by
      unfold Definable3 Q φ Consistent Fails Meets Rel Cap
      definable_terms)
  have hTf' := isFunction_of_isFunc hTf
  have key (α : ZFSet.{u}) (hα : α ∈ aleph1In N) := hTs α hα (by
    by_cases h : Q α (restrict T α)
    · exact ⟨_, zfNat_mem_iff.mpr one_lt_two, .inl ⟨rfl, h⟩⟩
    · exact ⟨∅, zfNat_mem_iff.mpr zero_lt_two, .inr ⟨rfl, h⟩⟩)
  have hT1 {β : ZFSet.{u}} (hβ : β ∈ aleph1In N) :
      ZFSet.pair β (zfNat 1) ∈ T ↔ apply T β = zfNat 1 :=
    ⟨apply_eq_of_mem hTf', fun h ↦ h ▸ pair_apply_mem hTf' ((dom_eq_of_isFunc hTf).symm ▸ hβ)⟩
  let G (α : ZFSet.{u}) := ZFSet.sep (fun e ↦ e ∈ Φ ∨ ∃ β ∈ insert α α,
    ZFSet.pair β (zfNat 1) ∈ T ∧ φ β e) (reqs d)
  let Ψ := ZFSet.sep (fun e ↦ e ∈ Φ ∨ ∃ β ∈ aleph1In N, ZFSet.pair β (zfNat 1) ∈ T ∧ φ β e)
    (reqs d)
  have hΨ : Ψ ∈ N := by
    refine sep_mem' hX ?_
    unfold φ
    definable_terms
  have ho := isOrdinal_aleph1In (M := N)
  have hsub {α β : ZFSet.{u}} (hβ : β ∈ aleph1In N) (hαβ : α ∈ insert β β) : G α ⊆ G β := by
    intro e he
    obtain ⟨heX, he⟩ := ZFSet.mem_sep.mp he
    refine ZFSet.mem_sep.mpr ⟨heX, he.imp_right fun ⟨δ, hδ, h⟩ ↦ ⟨δ, ?_, h⟩⟩
    rcases ZFSet.mem_insert_iff.mp hαβ with rfl | hαβ
    · exact hδ
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
    · exact ZFSet.mem_insert_of_mem _ hαβ
    · exact ZFSet.mem_insert_of_mem _ ((ho.mem hβ).isTransitive _ hαβ hδ)
  have hΨX : Ψ ⊆ reqs d := ZFSet.sep_subset
  refine ⟨Ψ, hΨ, fun e he ↦ ZFSet.mem_sep.mpr ⟨hΦX he, .inl he⟩, hΨX, ?_, fun e he ↦
    (ZFSet.mem_sep.mp he).2.imp_right fun ⟨_, _, _, y, hy, _, he⟩ ↦ ⟨y, hy, he⟩, fun y hy ↦ ?_⟩
  · refine hc.of_chain (I := {α | α ∈ aleph1In N ∧ ZFSet.pair α (zfNat 1) ∈ T}) (G := G)
      (fun α ⟨hα, hαT⟩ ↦ ?_) (fun i hi j hj ↦ ?_)
      (fun i _ e he ↦ ZFSet.mem_sep.mpr ⟨hΦX he, .inl he⟩) fun e he ↦ ?_
    · obtain ⟨-, Ψ', -, hΨ', he⟩ | ⟨h, -⟩ := key α hα
      · refine hΨ'.anti fun e hG ↦ ?_
        obtain ⟨heX, hG⟩ := ZFSet.mem_sep.mp hG
        refine (he e heX).mpr (hG.imp_right fun ⟨β, hβ, hβT, h⟩ ↦ ?_)
        rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
        · exact .inl h
        · exact .inr ⟨β, hβ, pair_mem_restrict.mpr ⟨hβT, hβ⟩, h⟩
      · exact (h01 (((hT1 hα).mp hαT).symm.trans h)).elim
    · rcases (ho.mem hi.1).mem_trichotomous (ho.mem hj.1) with h | h | h
      · exact .inl (hsub hj.1 (ZFSet.mem_insert_of_mem _ h))
      · exact .inl (h ▸ fun _ h ↦ h)
      · exact .inr (hsub hi.1 (ZFSet.mem_insert_of_mem _ h))
    · obtain ⟨heX, he⟩ := ZFSet.mem_sep.mp he
      exact he.imp_right fun ⟨β, hβ, hβT, h⟩ ↦ ⟨β, ⟨hβ, hβT⟩, ZFSet.mem_sep.mpr
        ⟨heX, .inr ⟨β, ZFSet.mem_insert _ _, hβT, h⟩⟩⟩
  · rw [or_iff_not_imp_right, not_not]
    intro hcon
    obtain ⟨α, hα, hαy⟩ := hss y hy
    have heX : ZFSet.pair (ZFSet.pair γ y) d.O ∈ reqs d :=
      mem_reqs.mpr ⟨⟨hγ, hy⟩, ZFSet.mem_insert _ _⟩
    have hαN := trans h1 hα
    have hQ : Q α (restrict T α) := by
      have hr := restrict_mem hT hαN
      let Ψ' := ZFSet.sep (fun e ↦ e ∈ Φ ∨ φ α e ∨ ∃ β ∈ α,
        ZFSet.pair β (zfNat 1) ∈ restrict T α ∧ φ β e) (reqs d)
      have hΨ' : Ψ' ∈ N := by
        refine sep_mem' hX ?_
        unfold φ
        definable_terms
      refine ⟨Ψ', (mem_powersetIn hX).mpr ⟨hΨ', ZFSet.sep_subset⟩, hcon.anti fun e he ↦ ?_,
        fun e he ↦ ZFSet.mem_sep.trans (and_iff_right he)⟩
      obtain ⟨heX, he | ⟨y', -, hy', rfl⟩ | ⟨β, hβ, hβT, h⟩⟩ := ZFSet.mem_sep.mp he
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨heX, .inl he⟩)
      · obtain rfl := (isFunction_of_isFunc hsf).2 _ _ _ hαy hy'
        exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨heX, .inr ⟨β,
          ho.isTransitive _ hα hβ, (pair_mem_restrict.mp hβT).1, h⟩⟩)
    obtain ⟨h, -⟩ | ⟨-, h⟩ := key α hα
    · exact ZFSet.mem_sep.mpr ⟨heX, .inr ⟨α, hα, (hT1 hα).mpr h, y, hy, hαy, rfl⟩⟩
    · exact (h hQ).elim

/-- The set `Ψ` consists of promises with index `γ` for the same function and for a maximal set of
labels, where `Φ` is the set of earlier promises. -/
private def Good (d : Frame.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (γ Φ Ψ : ZFSet.{u}) : Prop :=
  (∃ ρ ∈ d.O, ∀ e ∈ Ψ, ∃ y ∈ d.Z, e = ZFSet.pair (ZFSet.pair γ y) ρ) ∧
    ∃ Θ ∈ powersetIn N (reqs d), (∀ e ∈ reqs d, e ∈ Θ ↔ e ∈ Φ ∨ e ∈ Ψ) ∧ d.Consistent N Θ ∧
      ∀ y ∈ d.Z, (∃ e ∈ Ψ, ∃ o ∈ d.O, e = ZFSet.pair (ZFSet.pair γ y) o) ∨
        ¬ d.Consistent N (insert (ZFSet.pair (ZFSet.pair γ y) d.O) Θ)

private theorem exists_good (hd : d.In N) {V : ZFSet.{u}} (hV : IsPPointIn N V)
    (hs : HasSurjectionIn N (aleph1In N) d.Z) (hΦ : Φ ∈ N) (hγ : γ ∈ d.O)
    (hc : d.Consistent N Φ) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In N)
    (hΦδ : ∀ e ∈ Φ, ∃ γ' ∈ γ, ∃ y ∈ d.Z, ∃ o ∈ δ, e = ZFSet.pair (ZFSet.pair γ' y) o) :
    ∃ Ψ ∈ powersetIn N (reqs d), Good d N γ Φ Ψ := by
  have ho : ZFSet.IsOrdinal d.O := hd.index ▸ isOrdinal_aleph1In
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  have hδO : δ ∈ d.O := hd.index ▸ hδ
  have hγN := trans hO hγ
  have hδN := trans hO hδO
  have hZ := hd.Z
  have hX := reqs_mem hd
  have hΦX : Φ ⊆ reqs d := fun e he ↦ by
    obtain ⟨γ', hγ', y, hy, o, ho', rfl⟩ := hΦδ e he
    exact mem_reqs.mpr ⟨⟨ho.isTransitive _ hγ hγ', hy⟩, ZFSet.mem_insert_of_mem _
      (ho.isTransitive _ hδO ho')⟩
  obtain ⟨Φ₁, hΦ₁, hsub, hΦ₁X, hc₁, hnew, hmax⟩ := exists_maximal hd hs hΦ hΦX hγ hc
  obtain ⟨ρ, hρ, hp⟩ := hd.exists_promise hV (K := ZFSet.prod γ δ) (prod_mem hγN hδN)
    (isCountableIn_prod hγN hδN (isCountableIn_of_mem_aleph1In (hd.index ▸ hγ))
      (isCountableIn_of_mem_aleph1In hδ)) hγ
  have hρN := trans hO hρ
  let Ψ := ZFSet.sep (fun e ↦ ∃ y ∈ d.Z, e = ZFSet.pair (ZFSet.pair γ y) ρ ∧
    ZFSet.pair (ZFSet.pair γ y) d.O ∈ Φ₁) (reqs d)
  have hΨ : Ψ ∈ N := by
    refine sep_mem' hX ?_
    definable_terms
  have hΨX : Ψ ⊆ reqs d := ZFSet.sep_subset
  have hu : Φ ∪ Ψ ∈ N := union_mem hΦ hΨ
  refine ⟨Ψ, (mem_powersetIn hX).mpr ⟨hΨ, hΨX⟩, ⟨ρ, hρ, fun e he ↦
    let ⟨y, hy, h, _⟩ := (ZFSet.mem_sep.mp he).2; ⟨y, hy, h⟩⟩, Φ ∪ Ψ, (mem_powersetIn hX).mpr
      ⟨hu, fun e he ↦ (ZFSet.mem_union.mp he).elim (hΦX ·) (hΨX ·)⟩, fun e _ ↦ ZFSet.mem_union,
        hp Φ₁ _ hc₁ fun γ' hγ' y hy o ho' he ↦ ?_, fun y hy ↦ (hmax y hy).imp (fun h ↦ ?_)
          fun h hcon ↦ h (hcon.imp fun γ' hγ' y' hy' o ho' he ↦ ?_)⟩
  · rcases ZFSet.mem_union.mp he with he | he
    · refine .inl ⟨hsub he, ?_⟩
      obtain ⟨γ₁, hγ₁, y₁, -, o₁, ho₁, h⟩ := hΦδ _ he
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ZFSet.pair_mem_prod.mpr ⟨hγ₁, ho₁⟩
    · obtain ⟨-, y₁, -, h, h'⟩ := ZFSet.mem_sep.mp he
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact .inr ⟨rfl, rfl, h'⟩
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨mem_reqs.mpr ⟨⟨hγ, hy⟩, ZFSet.mem_insert_of_mem _ hρ⟩, y, hy, rfl,
      h⟩, ρ, hρ, rfl⟩
  · rcases ZFSet.mem_insert_iff.mp he with he | he₁
    · exact ⟨o, ho', he ▸ ZFSet.mem_insert _ _, .inl rfl⟩
    rcases hnew _ he₁ with he | ⟨y₁, -, h⟩
    · exact ⟨o, ho', ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl he)), .inl rfl⟩
    · obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨ρ, ZFSet.mem_insert_of_mem _ hρ, ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr
        (.inr (ZFSet.mem_sep.mpr ⟨mem_reqs.mpr ⟨⟨hγ', hy'⟩, ZFSet.mem_insert_of_mem _ hρ⟩, y', hy',
          rfl, he₁⟩))), .inr rfl⟩

/-- The set of the requirements in the values of `T` below `γ`. -/
private noncomputable def below (d : Frame.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (T γ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ γ' ∈ γ, ∃ Ψ ∈ powersetIn N (reqs d), ZFSet.pair γ' Ψ ∈ T ∧ e ∈ Ψ) (reqs d)

private theorem below_mem (hd : d.In N) {T γ : ZFSet.{u}} (hT : T ∈ N) (hγ : γ ∈ N) :
    below d N T γ ∈ N := by
  have hX := reqs_mem hd
  have hP := powersetIn_mem hX
  refine sep_mem' hX ?_
  definable_terms

/-- There is a sequence of sets of promises of length `ω₁` which are good over the earlier ones. -/
private theorem exists_promises (hd : d.In N) (hch : CHIn N)
    (hs : HasSurjectionIn N (aleph1In N) d.Z) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (powersetIn N (reqs d)) T ∧
      d.Consistent N (below d N T (aleph1In N)) ∧
      ∀ γ ∈ aleph1In N, Good d N γ (below d N T γ) (apply T γ) := by
  obtain ⟨V, hV⟩ := exists_pPoint_of_ch hch
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨hB, hZ, hF, hS, hC⟩ := And.intro hd.B (And.intro hd.Z (And.intro hd.F
    (And.intro hd.S hd.C)))
  have hX := reqs_mem hd
  have hPX := powersetIn_mem hX
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (R := fun γ r Ψ ↦
      ∃ Φ ∈ powersetIn N (reqs d), (∀ e ∈ reqs d, e ∈ Φ ↔ ∃ γ' ∈ γ, ∃ Ψ ∈ powersetIn N (reqs d),
        ZFSet.pair γ' Ψ ∈ r ∧ e ∈ Ψ) ∧ Good d N γ Φ Ψ) h1 ho hPX
    ((mem_powersetIn hX).mpr ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩) (by
      unfold Definable3 Good Consistent Fails Meets Rel Cap
      definable_terms)
  have hTf' := isFunction_of_isFunc hTf
  have hval {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : ZFSet.pair γ (apply T γ) ∈ T :=
    pair_apply_mem hTf' ((dom_eq_of_isFunc hTf).symm ▸ hγ)
  have hres {γ e : ZFSet.{u}} (he : e ∈ reqs d) : e ∈ below d N T γ ↔
      ∃ γ' ∈ γ, ∃ Ψ ∈ powersetIn N (reqs d), ZFSet.pair γ' Ψ ∈ restrict T γ ∧ e ∈ Ψ := by
    refine ZFSet.mem_sep.trans ((and_iff_right he).trans (exists_congr fun γ' ↦
      and_congr_right fun hγ' ↦ exists_congr fun Ψ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ ?_))
    exact ⟨fun h ↦ pair_mem_restrict.mpr ⟨h, hγ'⟩, fun h ↦ (pair_mem_restrict.mp h).1⟩
  -- the union of an initial segment of good sets is consistent
  have hcons {δ : ZFSet.{u}} (hδ : δ ⊆ aleph1In N)
      (hg : ∀ γ ∈ δ, Good d N γ (below d N T γ) (apply T γ)) : d.Consistent N (below d N T δ) := by
    refine (consistent_empty hd).of_chain (I := {γ | γ ∈ δ})
      (G := fun γ ↦ below d N T γ ∪ apply T γ) (fun γ hγ ↦ ?_) (fun i hi j hj ↦ ?_)
      (fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim) fun e he ↦ ?_
    · obtain ⟨-, Θ, -, he, hc, -⟩ := hg γ hγ
      refine hc.anti fun e h ↦ (he e ?_).mpr (ZFSet.mem_union.mp h)
      exact (ZFSet.mem_union.mp h).elim (ZFSet.sep_subset ·)
        (((mem_powersetIn hX).mp (apply_mem_codomain hTf (hδ hγ))).2 ·)
    · have hsub {i j : ZFSet.{u}} (hi : i ∈ δ) (hj : j ∈ δ) (hij : i ∈ j) :
          below d N T i ∪ apply T i ⊆ below d N T j ∪ apply T j := by
        intro e he
        refine ZFSet.mem_union.mpr (.inl ?_)
        rcases ZFSet.mem_union.mp he with he | he
        · obtain ⟨heX, γ', hγ', h⟩ := ZFSet.mem_sep.mp he
          exact ZFSet.mem_sep.mpr ⟨heX, γ', (ho.mem (hδ hj)).isTransitive _ hij hγ', h⟩
        · have hTi := apply_mem_codomain hTf (hδ hi)
          exact ZFSet.mem_sep.mpr ⟨((mem_powersetIn hX).mp hTi).2 he, i, hij, _, hTi,
            hval (hδ hi), he⟩
      rcases (ho.mem (hδ hi)).mem_trichotomous (ho.mem (hδ hj)) with h | h | h
      · exact .inl (hsub hi hj h)
      · exact .inl (h ▸ fun _ h ↦ h)
      · exact .inr (hsub hj hi h)
    · obtain ⟨-, γ, hγ, Ψ, -, hΨ, he⟩ := ZFSet.mem_sep.mp he
      obtain rfl := apply_eq_of_mem hTf' hΨ
      exact .inr ⟨γ, hγ, ZFSet.mem_union.mpr (.inr he)⟩
  have key (γ : ZFSet.{u}) : γ ∈ aleph1In N → Good d N γ (below d N T γ) (apply T γ) := by
    induction γ using ZFSet.inductionOn with
    | _ γ ih =>
      intro hγ
      have hγN := trans h1 hγ
      have hγs : γ ⊆ aleph1In N := fun x hx ↦ ho.isTransitive _ hγ hx
      have hgood (γ' : ZFSet.{u}) (h : γ' ∈ γ) := ih γ' h (hγs h)
      have hbN := below_mem hd hT hγN
      obtain ⟨δ, hδ, hδs⟩ := exists_countable_bound hγN (isCountableIn_of_mem_aleph1In hγ)
        (R := fun γ' ρ ↦ ∀ Ψ ∈ powersetIn N (reqs d), ZFSet.pair γ' Ψ ∈ T → ∀ e ∈ Ψ,
          ∃ y ∈ d.Z, e = ZFSet.pair (ZFSet.pair γ' y) ρ) (by
          unfold Definable2
          definable_terms) fun γ' hγ' ↦ by
          obtain ⟨⟨ρ, hρ, h⟩, -⟩ := hgood γ' hγ'
          exact ⟨ρ, hd.index ▸ hρ, fun Ψ _ hΨ ↦ apply_eq_of_mem hTf' hΨ ▸ h⟩
      obtain ⟨Ψ, hΨ, hg⟩ := exists_good hd hV hs hbN (hd.index.symm ▸ hγ) (hcons hγs hgood) hδ
        fun e he ↦ by
          obtain ⟨-, γ', hγ', Ψ, hΨ, hγΨ, he⟩ := ZFSet.mem_sep.mp he
          obtain ⟨ρ, hρ, h⟩ := hδs γ' hγ'
          obtain ⟨y, hy, he⟩ := h Ψ hΨ hγΨ e he
          exact ⟨γ', hγ', y, hy, ρ, hρ, he⟩
      obtain ⟨Φ, hΦ, he, h⟩ := hTs γ hγ ⟨Ψ, hΨ, _, (mem_powersetIn hX).mpr
        ⟨hbN, ZFSet.sep_subset⟩, fun e he ↦ hres he, hg⟩
      have : Φ = below d N T γ := by
        ext e
        constructor
        · intro h
          have heX := ((mem_powersetIn hX).mp hΦ).2 h
          exact (hres heX).mpr ((he e heX).mp h)
        · intro h
          have heX := (ZFSet.mem_sep.mp h).1
          exact (he e heX).mpr ((hres heX).mp h)
      exact this ▸ h
  exact ⟨T, hT, hTf, hcons (fun _ h ↦ h) key, key⟩

/-- **An ultrafilter for all labels.** Under the continuum hypothesis there is an ultrafilter which
keeps the family unbounded with labels. -/
theorem In.exists_preserving (hd : d.In N) (hch : CHIn N)
    (hs : HasSurjectionIn N (aleph1In N) d.Z) :
    ∃ U, Preserving N d.O d.B d.Z d.F d.S U := by
  obtain ⟨T, hT, hTf, hcon, hgood⟩ := exists_promises hd hch hs
  have hO : d.O ∈ N := hd.index ▸ aleph1In_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hB, hZ, hF, hS, hC⟩ := And.intro hd.B (And.intro hd.Z (And.intro hd.F
    (And.intro hd.S hd.C)))
  have hX := reqs_mem hd
  have hPX := powersetIn_mem hX
  have hTf' := isFunction_of_isFunc hTf
  have hval {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : ZFSet.pair γ (apply T γ) ∈ T :=
    pair_apply_mem hTf' ((dom_eq_of_isFunc hTf).symm ▸ hγ)
  obtain ⟨W, hW0, hW⟩ := ((consistent_iff hd ZFSet.sep_subset).mpr hcon).exists_ultrafilter
  have hW : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W →
      ¬ d.Fails (below d N T (aleph1In N)) A := fun A hA hAω hAW h ↦
    hW A hA hAω hAW ((fails_iff hd ZFSet.sep_subset).mpr h)
  -- positive relations have been promised
  have hprom {γ y : ZFSet.{u}} (hγ : γ ∈ aleph1In N) (hy : y ∈ d.Z)
      (hrow : ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ∀ m ∈ ZFSet.omega.{u},
        d.Meets γ y d.O m A) :
      ∃ o ∈ d.O, ZFSet.pair (ZFSet.pair γ y) o ∈ apply T γ := by
    obtain ⟨-, Θ, hΘ, hΘe, -, hmax⟩ := hgood γ hγ
    rcases hmax y hy with ⟨e, he, o, ho, rfl⟩ | h
    · exact ⟨o, ho, he⟩
    refine (h fun k hk g hg hgf ↦ ?_).elim
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, hj, hjW⟩ := exists_fibre_mem hW0 k hgf
    have hjN := fibre_mem hg (trans (trans hω hk) hj)
    refine ⟨j, hj, _, hjN, ZFSet.sep_subset, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx), ?_⟩
    rintro (hb | ⟨γ', hγ', y', hy', o, ho, he, m, hm, hno⟩)
    · exact hW _ hjN ZFSet.sep_subset hjW (.inl hb)
    rcases ZFSet.mem_insert_iff.mp he with he | he
    · obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact hno (hrow _ hjN ZFSet.sep_subset hjW m hm)
    · refine hW _ hjN ZFSet.sep_subset hjW (.inr ⟨γ', hγ', y', hy', o, ho, ?_, m, hm, hno⟩)
      have heX := ((mem_powersetIn hX).mp hΘ).2 he
      rcases (hΘe _ heX).mp he with he | he
      · obtain ⟨-, γ₁, hγ₁, h⟩ := ZFSet.mem_sep.mp he
        exact ZFSet.mem_sep.mpr ⟨heX, γ₁, isOrdinal_aleph1In.isTransitive _ hγ hγ₁, h⟩
      · exact ZFSet.mem_sep.mpr ⟨heX, γ, hγ, _, apply_mem_codomain hTf hγ, hval hγ, he⟩
  -- promises are kept
  have hkeep {γ y o A m : ZFSet.{u}} (hA : A ∈ N) (hAω : A ⊆ ZFSet.omega) (hAW : {x | x ∈ A} ∈ W)
      (hγ : γ ∈ aleph1In N) (hy : y ∈ d.Z) (ho : o ∈ d.O)
      (hp : ZFSet.pair (ZFSet.pair γ y) o ∈ apply T γ) (hm : m ∈ ZFSet.omega) :
      d.Meets γ y o m A := by
    by_contra h
    have hTγ := apply_mem_codomain hTf hγ
    exact hW A hA hAω hAW (.inr ⟨γ, hd.index.symm ▸ hγ, y, hy, o, ZFSet.mem_insert_of_mem _ ho,
      ZFSet.mem_sep.mpr ⟨((mem_powersetIn hX).mp hTγ).2 hp, γ, hγ, _, hTγ, hval hγ, hp⟩, m, hm, h⟩)
  have hunb {A : ZFSet.{u}} (hA : A ∈ N) (hAω : A ⊆ ZFSet.omega) (hAW : {x | x ∈ A} ∈ W)
      (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) : ∃ k ∈ A, m ⊆ k := by
    by_contra! hno
    refine hW A hA hAω hAW (.inl ⟨m, hm, fun k hk ↦ ?_⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have h := hno k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hAω hk)
    exact zfNat_mem_iff.mpr (not_le.mp fun hle ↦ h (zfNat_subset_iff.mpr hle))
  let U := ZFSet.sep (fun A ↦ ∃ γ ∈ aleph1In N, (∃ Ψ ∈ powersetIn N (reqs d),
      ZFSet.pair γ Ψ ∈ T ∧ ∃ o ∈ d.O, ZFSet.pair (ZFSet.pair γ ∅) o ∈ Ψ) ∧
    ∀ t ∈ d.S, ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ∀ O ∈ d.F,
      ZFSet.pair γ (ZFSet.pair t (ZFSet.pair n (ZFSet.pair v O))) ∈ d.C → ∃ k ∈ A, k ∈ t)
        (powersetIn N ZFSet.omega)
  have hP := powersetIn_mem (M := N) hω
  have h0N := empty_mem N
  have hUN : U ∈ N := by
    refine sep_mem' hP ?_
    definable_terms
  have hU {A : ZFSet.{u}} : A ∈ U ↔ A ∈ N ∧ A ⊆ ZFSet.omega ∧ {x | x ∈ A} ∈ W := by
    refine ZFSet.mem_sep.trans ?_
    rw [mem_powersetIn hω, and_assoc]
    refine and_congr_right fun hA ↦ and_congr_right fun hAω ↦ ⟨?_, fun hAW ↦ ?_⟩
    · rintro ⟨γ, hγ, ⟨Ψ, -, hΨ, o, ho, hoΨ⟩, h⟩
      obtain rfl := apply_eq_of_mem hTf' hΨ
      by_contra hno
      have hcW : {x | x ∈ ZFSet.omega \ A} ∈ W := by
        filter_upwards [hW0, Ultrafilter.compl_mem_iff_notMem.mpr hno] with x hx hxA
        exact ZFSet.mem_sdiff.mpr ⟨hx, hxA⟩
      obtain ⟨n, hn, -, t, ht, htA, v, hv, ⟨O, hO, -, hC⟩, -⟩ := hkeep (sdiff_mem hω hA)
        (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) hcW hγ hd.zero_label ho hoΨ ZFSet.omega_zero
      obtain ⟨k, hk, hkt⟩ := h t ht n hn v hv O hO hC
      exact (ZFSet.mem_sdiff.mp (htA hkt)).2 hk
    · let D := ZFSet.sep (fun x ↦ ∃ n ∈ A,
        x = ZFSet.pair {n} (ZFSet.pair n (ZFSet.pair ∅ ∅)))
          (ZFSet.prod d.S (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega d.F)))
      have hD : D ∈ N := by
        refine sep_mem' (prod_mem hS (prod_mem hω (prod_mem hω hF))) ?_
        definable_terms
      obtain ⟨γ, hγ, hγD⟩ := hd.codes D hD ZFSet.sep_subset
      have hγ : γ ∈ aleph1In N := hd.index ▸ hγ
      obtain ⟨o, ho, hp⟩ := hprom hγ hd.zero_label fun A' hA' hA'ω hA'W m hm ↦ by
        obtain ⟨n, hn, hmn⟩ := hunb (inter_mem hA hA') (fun _ h ↦ hAω (ZFSet.mem_inter.mp h).1)
          (by filter_upwards [hAW, hA'W] with x hx hx' using ZFSet.mem_inter.mpr ⟨hx, hx'⟩) m hm
        obtain ⟨hnA, hnA'⟩ := ZFSet.mem_inter.mp hn
        have hs : ({n} : ZFSet.{u}) ∈ d.S := (hd.finite _).mpr ⟨fun z hz ↦
          ZFSet.mem_singleton.mp hz ▸ hAω hnA, (Set.finite_singleton n).subset fun z hz ↦
            ZFSet.mem_singleton.mp hz⟩
        exact ⟨n, hAω hnA, hmn, {n}, hs, fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hnA', ∅,
          ZFSet.omega_zero, ⟨∅, hd.zero_finite, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
            (hγD _).mpr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr
              ⟨hAω hnA, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hd.zero_finite⟩⟩⟩, n, hnA,
                rfl⟩)⟩, .inl rfl⟩
      refine ⟨γ, hγ, ⟨_, apply_mem_codomain hTf hγ, hval hγ, o, ho, hp⟩, fun t _ n _ v _ O _ h ↦ ?_⟩
      obtain ⟨-, n', hn', he⟩ := ZFSet.mem_sep.mp ((hγD _).mp h)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      exact ⟨n', hn', ZFSet.mem_singleton.mpr rfl⟩
  refine ⟨U, hUN, fun A hA ↦ (hU.mp hA).2.1, hU.mpr ⟨hω, fun _ h ↦ h, hW0⟩, ?_, ?_, ?_, ?_⟩
  · intro A hA A' hA'
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    obtain ⟨hA', _, hAW'⟩ := hU.mp hA'
    refine hU.mpr ⟨inter_mem hA hA', fun _ h ↦ hAω (ZFSet.mem_inter.mp h).1, ?_⟩
    filter_upwards [hAW, hAW'] with x hx hx' using ZFSet.mem_inter.mpr ⟨hx, hx'⟩
  · intro A hA hAω
    by_cases h : {x | x ∈ A} ∈ W
    · exact .inl (hU.mpr ⟨hA, hAω, h⟩)
    refine .inr (hU.mpr ⟨sdiff_mem hω hA, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, ?_⟩)
    filter_upwards [hW0, Ultrafilter.compl_mem_iff_notMem.mpr h] with x hx hxA
    exact ZFSet.mem_sdiff.mpr ⟨hx, hxA⟩
  · intro A hA m hm
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    exact hunb hA hAω hAW m hm
  · intro D hD
    have hY := prod_mem hS (prod_mem hω (prod_mem hω hF))
    obtain ⟨γ, hγ, hγD⟩ := hd.codes _ (inter_mem hD hY) fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have hγ : γ ∈ aleph1In N := hd.index ▸ hγ
    have hrel {y t n v : ZFSet.{u}} (ht : t ∈ d.S) (hn : n ∈ ZFSet.omega.{u})
        (hv : v ∈ ZFSet.omega.{u}) : d.Rel γ y t n v ↔ ∃ O ∈ d.F, (∀ k ∈ O, k ∉ y) ∧
          ZFSet.pair t (ZFSet.pair n (ZFSet.pair v O)) ∈ D :=
      exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_right fun _ ↦ (hγD _).trans
        (ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr
          ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hO⟩⟩⟩)))
    obtain ⟨⟨ρ, hρ, hρs⟩, -⟩ := hgood γ hγ
    refine ⟨ρ, hρ, fun y hy hrow A hA m hm ↦ ?_⟩
    obtain ⟨o, ho, hp⟩ := hprom hγ hy fun A hA hAω hAW m hm ↦ by
      obtain ⟨n, hn, hmn, t, ht, htA, v, hv, h, -⟩ := hrow A (hU.mpr ⟨hA, hAω, hAW⟩) m hm
      exact ⟨n, hn, hmn, t, ht, htA, v, hv, (hrel ht hn hv).mpr h, .inl rfl⟩
    obtain ⟨y', -, he⟩ := hρs _ hp
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    obtain ⟨n, hn, hmn, t, ht, htA, v, hv, h, hcap⟩ := hkeep hA hAω hAW hγ hy ho hp hm
    exact ⟨n, hn, hmn, t, ht, htA, v, hv, (hrel ht hn hv).mp h, hcap.resolve_left fun h ↦
      ZFSet.mem_irrefl _ (h ▸ ho : d.O ∈ d.O)⟩

end Frame

end TopologyByExample.Forcing.CanjarQSet
