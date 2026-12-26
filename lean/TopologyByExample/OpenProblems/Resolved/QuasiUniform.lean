/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Generic
import Mathlib.Order.Zorn
import Mathlib.Data.Nat.Sqrt

/-!
# Anti-atoms in the lattice of quasi-uniformities

On the set of all pairs `(a, b)` of finite sequences of natural numbers of the same length there is
a quasi-uniformity that is an anti-atom and is not transitive. On the same set there are a preorder
`T` and a quasi-uniformity that does not contain `T`, although `T` belongs to every anti-atom that
contains the quasi-uniformity. So a quasi-uniformity need not be an infimum of anti-atoms, and a
maximal quasi-uniformity among those that do not contain `T` need not be an anti-atom.

This answers questions of E. de Jager and H.-P. A. Künzi (Questions 2, 3 and 4 in Chapter 64 of
*Open Problems in Topology II*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.QuasiUniform

open Opit2Ch57To70 Generic

/-! ### Generated quasi-uniformities and maximal ones -/

private theorem isQuasiUniformity_generate {X : Type} {𝒦 : Set (Set (X × X))}
    (h1 : ∀ K ∈ 𝒦, ∀ x, (x, x) ∈ K)
    (h2 : ∀ K ∈ 𝒦, ∃ V ∈ 𝒦, ∀ x y z, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ K) :
    IsQuasiUniformity (generate 𝒦) := by
  constructor
  · intro U hU
    induction hU with
    | basic h => exact h1 _ h
    | univ => exact fun x ↦ mem_univ _
    | superset _ h ih => exact fun x ↦ h (ih x)
    | inter _ _ ih ih' => exact fun x ↦ ⟨ih x, ih' x⟩
  · intro U hU
    induction hU with
    | basic h =>
      obtain ⟨V, hV, h'⟩ := h2 _ h
      exact ⟨V, GenerateSets.basic hV, h'⟩
    | univ => exact ⟨univ, univ_mem, fun _ _ _ _ _ ↦ mem_univ _⟩
    | superset _ h ih =>
      obtain ⟨V, hV, h'⟩ := ih
      exact ⟨V, hV, fun x y z hxy hyz ↦ h (h' x y z hxy hyz)⟩
    | inter _ _ ih ih' =>
      obtain ⟨V, hV, h'⟩ := ih
      obtain ⟨V', hV', h''⟩ := ih'
      exact ⟨V ∩ V', inter_mem hV hV', fun x y z hxy hyz ↦
        ⟨h' x y z hxy.1 hyz.1, h'' x y z hxy.2 hyz.2⟩⟩

/-- A quasi-uniformity that does not contain a given relation is contained in a maximal one. -/
private theorem exists_maximal {X : Type} {𝒬 : Filter (X × X)} (h𝒬 : IsQuasiUniformity 𝒬)
    {T : Set (X × X)} (hT : T ∉ 𝒬) : ∃ 𝒜 ≤ 𝒬, IsQuasiUniformity 𝒜 ∧ T ∉ 𝒜 ∧
      ∀ ℛ : Filter (X × X), IsQuasiUniformity ℛ → ℛ ≤ 𝒜 → T ∉ ℛ → ℛ = 𝒜 := by
  obtain ⟨𝒜, h𝒜, hmax⟩ := zorn_le_nonempty₀ (α := (Filter (X × X))ᵒᵈ)
    {ℛ | IsQuasiUniformity (OrderDual.ofDual ℛ) ∧ T ∉ OrderDual.ofDual ℛ} (fun c hc hchain y hy ↦ by
      let c' : Set (Filter (X × X)) := OrderDual.toDual ⁻¹' c
      have hdir : DirectedOn (· ≥ ·) c' := fun a ha b hb ↦ by
        rcases hchain.total ha hb with h | h
        · exact ⟨b, hb, h, le_rfl⟩
        · exact ⟨a, ha, le_rfl, h⟩
      have hmem (V : Set (X × X)) : V ∈ sInf c' ↔ ∃ f ∈ c', V ∈ f := by
        have : Nonempty c' := ⟨⟨_, hy⟩⟩
        rw [sInf_eq_iInf', mem_iInf_of_directed (directedOn_iff_directed.mp hdir)]
        simp only [Subtype.exists, exists_prop]
      refine ⟨OrderDual.toDual (sInf c'), ⟨⟨fun U hU ↦ ?_, fun U hU ↦ ?_⟩, fun hU ↦ ?_⟩,
        fun f hf ↦ sInf_le (show OrderDual.ofDual f ∈ c' from hf)⟩
      · obtain ⟨f, hf, hUf⟩ := (hmem U).mp hU
        exact (hc hf).1.1 U hUf
      · obtain ⟨f, hf, hUf⟩ := (hmem U).mp hU
        obtain ⟨V, hV, h⟩ := (hc hf).1.2 U hUf
        exact ⟨V, (hmem V).mpr ⟨f, hf, hV⟩, h⟩
      · obtain ⟨f, hf, hUf⟩ := (hmem T).mp hU
        exact (hc hf).2 hUf) (OrderDual.toDual 𝒬) ⟨h𝒬, hT⟩
  refine ⟨OrderDual.ofDual 𝒜, h𝒜, hmax.1.1, hmax.1.2, fun ℛ hℛ hle hTℛ ↦ ?_⟩
  exact le_antisymm hle (hmax.2 (y := OrderDual.toDual ℛ) ⟨hℛ, hTℛ⟩ hle)

/-! ### The set and the filter of large relations -/

/-- Pairs of sequences of length `k`. -/
private abbrev P (k : ℕ) : Type := (Fin k → ℕ) × (Fin k → ℕ)

/-- Pairs of finite sequences of the same length. -/
private abbrev X : Type := Σ k, P k

/-- The relation on the whole set given by relations between pairs of sequences of a given
length. -/
private def lift (R : ∀ k, P k → P k → Prop) : Set (X × X) :=
  {p | ∃ k A C, p = (⟨k, A⟩, ⟨k, C⟩) ∧ R k A C}

private theorem mem_lift {R : ∀ k, P k → P k → Prop} {k : ℕ} {A C : P k} :
    ((⟨k, A⟩, ⟨k, C⟩) : X × X) ∈ lift R ↔ R k A C := by
  constructor
  · rintro ⟨k', A', C', h, hR⟩
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    obtain ⟨rfl, h1⟩ := Sigma.mk.inj h1
    obtain rfl := eq_of_heq h1
    obtain rfl := eq_of_heq (Sigma.mk.inj h2).2
    exact hR
  · exact fun h ↦ ⟨k, A, C, rfl, h⟩

private theorem lift_comp {R R' : ∀ k, P k → P k → Prop}
    (h : ∀ k A B C, R k A B → R k B C → R' k A C) (x y z : X) (hxy : (x, y) ∈ lift R)
    (hyz : (y, z) ∈ lift R) : (x, z) ∈ lift R' := by
  obtain ⟨k, A, B, he, hAB⟩ := hxy
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
  obtain ⟨k', B', C, he, hBC⟩ := hyz
  obtain ⟨h1, rfl⟩ := Prod.mk.inj he
  obtain ⟨rfl, h1⟩ := Sigma.mk.inj h1
  obtain rfl := eq_of_heq h1
  exact mem_lift.mpr (h _ _ _ _ hAB hBC)

/-- The set of indices at which two pairs of sequences are different. -/
private def diff {k : ℕ} (A C : P k) : Finset (Fin k) :=
  Finset.univ.filter fun j ↦ A.1 j ≠ C.1 j ∨ A.2 j ≠ C.2 j

private theorem diff_self {k : ℕ} (A : P k) : diff A A = ∅ := by simp [diff]

private theorem eq_of_diff {k : ℕ} {A C : P k} (h : diff A C = ∅) : A = C := by
  have h1 (j) : A.1 j = C.1 j ∧ A.2 j = C.2 j := by
    by_contra hcon
    have : j ∈ diff A C := by
      simp only [diff, Finset.mem_filter, Finset.mem_univ, true_and]
      by_cases h' : A.1 j = C.1 j
      · exact Or.inr fun h'' ↦ hcon ⟨h', h''⟩
      · exact Or.inl h'
    simp [h] at this
  exact Prod.ext (funext fun j ↦ (h1 j).1) (funext fun j ↦ (h1 j).2)

private theorem diff_subset {k : ℕ} (A B C : P k) : diff A C ⊆ diff A B ∪ diff B C := by
  intro j hj
  simp only [diff, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
  by_contra hcon
  push Not at hcon
  rcases hj with h | h
  · exact h (hcon.1.1.trans hcon.2.1)
  · exact h (hcon.1.2.trans hcon.2.2)

variable {𝓤 : Ultrafilter ℕ}

private theorem diff_sel {S : ℕ → Set ℕ} (hS : Sys 𝓤 S) {k : ℕ} {a c b : Fin k → ℕ}
    (h : Gen S a c b) (F : Finset (Fin k)) : diff (a, b) (sel F a c, b) = F := by
  ext j
  simpa [diff] using h.ne_iff hS F j

/-- The filter of the relations that for all large `k` allow the replacement of one term outside a
small set of indices in a generic sequence. -/
private def large (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) : Filter (X × X) where
  sets := {U | ∃ n N, ∀ k ≥ N, ∃ (S : ℕ → Set ℕ) (Y : Finset (Fin k)), Sys 𝓤 S ∧
    Y.card ≤ n * k.sqrt ∧ ∀ a c b, Gen S a c b → ∀ j ∉ Y,
      ((⟨k, (a, b)⟩, ⟨k, (sel {j} a c, b)⟩) : X × X) ∈ U}
  univ_sets := by
    obtain ⟨S, hS⟩ := exists_sys h𝓤
    exact ⟨0, 0, fun k _ ↦ ⟨S, ∅, hS, by simp, fun _ _ _ _ _ _ ↦ mem_univ _⟩⟩
  sets_of_superset := by
    rintro U V ⟨n, N, h⟩ hUV
    refine ⟨n, N, fun k hk ↦ ?_⟩
    obtain ⟨S, Y, hS, hY, h'⟩ := h k hk
    exact ⟨S, Y, hS, hY, fun a c b hg j hj ↦ hUV (h' a c b hg j hj)⟩
  inter_sets := by
    rintro U V ⟨n, N, h⟩ ⟨n', N', h'⟩
    refine ⟨n + n', max N N', fun k hk ↦ ?_⟩
    obtain ⟨S, Y, hS, hY, h1⟩ := h k ((le_max_left _ _).trans hk)
    obtain ⟨S', Y', hS', hY', h2⟩ := h' k ((le_max_right _ _).trans hk)
    refine ⟨_, Y ∪ Y', hS.inter hS', ?_, fun a c b hg j hj ↦ ⟨?_, ?_⟩⟩
    · rw [add_mul]
      exact (Finset.card_union_le _ _).trans (add_le_add hY hY')
    · exact h1 a c b (hg.mono fun n ↦ inter_subset_left) j fun h ↦
        hj (Finset.mem_union_left _ h)
    · exact h2 a c b (hg.mono fun n ↦ inter_subset_right) j fun h ↦
        hj (Finset.mem_union_right _ h)

/-- Each relation in the filter contains a pair of points that differ at exactly one index. -/
private theorem exists_pair {h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite} {U : Set (X × X)}
    (hU : U ∈ large h𝓤) : ∃ (k : ℕ) (A C : P k), (diff A C).card = 1 ∧
      ((⟨k, A⟩, ⟨k, C⟩) : X × X) ∈ U := by
  obtain ⟨n, N, h⟩ := hU
  let m := max n N + 1
  have hm : N ≤ m * m := by
    have h1 : N ≤ m := (le_max_right n N).trans (Nat.le_succ _)
    exact h1.trans (Nat.le_mul_self m)
  obtain ⟨S, Y, hS, hY, h'⟩ := h (m * m) hm
  obtain ⟨j, hj⟩ : ∃ j, j ∉ Y := by
    by_contra! hcon
    have h1 : Y = Finset.univ := Finset.eq_univ_of_forall hcon
    rw [h1, Finset.card_univ, Fintype.card_fin, Nat.sqrt_eq] at hY
    have h2 : n < m := Nat.lt_succ_of_le (le_max_left n N)
    have h3 : n * m < m * m := Nat.mul_lt_mul_of_pos_right h2 (Nat.succ_pos _)
    omega
  obtain ⟨a, c, -, b, hg, -⟩ := exists_gen hS (m * m)
  refine ⟨m * m, (a, b), (sel {j} a c, b), ?_, h' a c b hg j hj⟩
  rw [diff_sel hS hg, Finset.card_singleton]

/-! ### The preorders of generic replacements -/

/-- The preorders given by generic replacements outside sets of indices of bounded size. -/
private def steps (𝓤 : Ultrafilter ℕ) (r : ℕ → ℕ) : Set (Set (X × X)) :=
  {K | ∃ (S : ℕ → ℕ → Set ℕ) (Y : ∀ k, Finset (Fin k)), (∀ k, Sys 𝓤 (S k)) ∧
    (∀ k, (Y k).card ≤ r k) ∧ K = lift fun k ↦ Step (S k) (Y k)}

private theorem steps_refl {r : ℕ → ℕ} {K : Set (X × X)} (hK : K ∈ steps 𝓤 r) (x : X) :
    (x, x) ∈ K := by
  obtain ⟨S, Y, -, -, rfl⟩ := hK
  exact ⟨x.1, x.2, x.2, rfl, Or.inl rfl⟩

private theorem steps_trans {r : ℕ → ℕ} {K : Set (X × X)} (hK : K ∈ steps 𝓤 r) (x y z : X)
    (hxy : (x, y) ∈ K) (hyz : (y, z) ∈ K) : (x, z) ∈ K := by
  obtain ⟨S, Y, hS, -, rfl⟩ := hK
  exact lift_comp (R := fun k ↦ Step (S k) (Y k)) (R' := fun k ↦ Step (S k) (Y k))
    (fun k A B C h h' ↦ Step.trans (hS k) h h') x y z hxy hyz

private theorem steps_large {h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite} {r : ℕ → ℕ}
    (hr : ∀ k ≥ 1, r k ≤ k.sqrt) {K : Set (X × X)} (hK : K ∈ steps 𝓤 r) : K ∈ large h𝓤 := by
  obtain ⟨S, Y, hS, hY, rfl⟩ := hK
  refine ⟨1, 1, fun k hk ↦ ⟨S k, Y k, hS k, ?_, fun a c b hg j hj ↦ mem_lift.mpr ?_⟩⟩
  · rw [one_mul]
    exact (hY k).trans (hr k hk)
  · exact Or.inr ⟨a, c, b, {j}, hg, by simpa using hj, rfl, rfl⟩

/-! ### An anti-atom that is not transitive -/

/-- For a transitive relation in which related points differ at few indices, there is a preorder of
generic replacements that has only the diagonal in common with it. -/
private theorem exists_step_transitive (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) {k r : ℕ}
    (T : P k → P k → Prop) (hT : ∀ A B C, T A B → T B C → T A C)
    (hd : ∀ A C, T A C → (diff A C).card ≤ r) : ∃ (S : ℕ → Set ℕ) (Y : Finset (Fin k)),
      Sys 𝓤 S ∧ Y.card ≤ r ∧ ∀ A C, Step S Y A C → T A C → A = C := by
  classical
  obtain ⟨Φ, S, hS, hΦ⟩ := exists_type h𝓤 T
  have hunion {F F' : Finset (Fin k)} (hF : Φ F) (hF' : Φ F') (hdis : Disjoint F F') :
      Φ (F ∪ F') := by
    obtain ⟨a, c, b, B, hg, h1, h2⟩ := exists_comp hS hΦ hF hF' hdis
    exact (hΦ a c b hg _).mp (hT _ _ _ h1 h2)
  obtain ⟨Y, hY, hmax⟩ : ∃ Y, (Y = ∅ ∨ Φ Y) ∧ ∀ F, Φ F → Disjoint F Y → F = ∅ := by
    obtain ⟨Y, hY, hmax⟩ := Finset.exists_max_image
      (Finset.univ.filter fun Y : Finset (Fin k) ↦ Y = ∅ ∨ Φ Y) Finset.card ⟨∅, by simp⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hY hmax
    refine ⟨Y, hY, fun F hF hdis ↦ ?_⟩
    have h1 : Φ (F ∪ Y) := by
      rcases hY with rfl | hY
      · rwa [Finset.union_empty]
      · exact hunion hF hY hdis
    have h2 := hmax _ (Or.inr h1)
    rw [Finset.card_union_of_disjoint hdis] at h2
    exact Finset.card_eq_zero.mp (by omega)
  refine ⟨S, Y, hS, ?_, ?_⟩
  · rcases hY with rfl | hY
    · simp
    · obtain ⟨a, c, -, b, hg, -⟩ := exists_gen hS k
      have := hd _ _ ((hΦ a c b hg Y).mpr hY)
      rwa [diff_sel hS hg] at this
  · rintro A C (h | ⟨a, c, b, F, hg, hF, rfl, rfl⟩) hTAC
    · exact h
    · have hF0 := hmax F ((hΦ a c b hg F).mp hTAC) hF
      refine eq_of_diff ?_
      rw [diff_sel hS hg, hF0]

/-- The entourages of the quasi-uniformity given by the number of different terms. -/
private def ent (m : ℕ) : Set (X × X) := lift fun k A C ↦ m * (diff A C).card ≤ k.sqrt

/-- There is an anti-atom in the lattice of quasi-uniformities that is not transitive. -/
public theorem op4112 : KunziNonTransitiveAntiAtomQuasiUniformity := by
  have h𝓤 : (hyperfilter ℕ : Filter ℕ) ≤ cofinite := hyperfilter_le_cofinite
  let 𝒦 : Set (Set (X × X)) := range ent ∪ steps (hyperfilter ℕ) Nat.sqrt
  have hle : generate 𝒦 ≥ large h𝓤 := le_generate_iff.mpr <| by
    rintro _ (⟨m, rfl⟩ | hK)
    · obtain ⟨S, hS⟩ := exists_sys h𝓤
      refine ⟨0, m * m, fun k hk ↦ ⟨S, ∅, hS, by simp, fun a c b hg j _ ↦ mem_lift.mpr ?_⟩⟩
      rw [diff_sel hS hg, Finset.card_singleton, mul_one]
      exact Nat.le_sqrt.mpr hk
    · exact steps_large (fun _ _ ↦ le_rfl) hK
  have hΔ : {p : X × X | p.1 = p.2} ∉ generate 𝒦 := fun h ↦ by
    obtain ⟨k, A, C, h1, h2⟩ := exists_pair (hle h)
    have h2 : (⟨k, A⟩ : X) = ⟨k, C⟩ := h2
    rw [eq_of_heq (Sigma.mk.inj h2).2, diff_self] at h1
    simp at h1
  have hQU : IsQuasiUniformity (generate 𝒦) := by
    refine isQuasiUniformity_generate ?_ ?_
    · rintro _ (⟨m, rfl⟩ | hK) x
      · exact ⟨x.1, x.2, x.2, rfl, by simp [diff_self]⟩
      · exact steps_refl hK x
    · rintro K (⟨m, rfl⟩ | hK)
      · refine ⟨ent (2 * m), Or.inl ⟨_, rfl⟩, lift_comp fun k A B C h h' ↦ ?_⟩
        have h1 := (Finset.card_le_card (diff_subset A B C)).trans (Finset.card_union_le _ _)
        have h2 := Nat.mul_le_mul_left m h1
        rw [mul_add] at h2
        rw [mul_assoc] at h h'
        omega
      · exact ⟨K, Or.inr hK, steps_trans hK⟩
  obtain ⟨𝒜, h𝒜, h1, h2, h3⟩ := exists_maximal hQU hΔ
  refine ⟨X, 𝒜, ⟨h1, h2, fun ℛ hℛ hle' hΔ' ↦ h3 ℛ hℛ hle' hΔ'⟩, fun htr ↦ h2 ?_⟩
  obtain ⟨V, hV, hVU, hVt⟩ := htr.2 _ (h𝒜 (GenerateSets.basic (Or.inl ⟨1, rfl⟩)))
  choose S Y hS hY hSY using fun k ↦ exists_step_transitive h𝓤 (r := k.sqrt)
    (fun A C : P k ↦ ((⟨k, A⟩, ⟨k, C⟩) : X × X) ∈ V) (fun A B C ↦ hVt _ _ _) fun A C h ↦ by
      have := mem_lift.mp (hVU h)
      rwa [one_mul] at this
  have hK : lift (fun k ↦ Step (S k) (Y k)) ∈ 𝒜 :=
    h𝒜 (GenerateSets.basic (Or.inr ⟨S, Y, hS, hY, rfl⟩))
  refine mem_of_superset (inter_mem hV hK) ?_
  rintro _ ⟨hp, ⟨k, A, C, rfl, hAC⟩⟩
  exact congrArg (Sigma.mk k) (hSY k A C hAC hp)

/-! ### A preorder that belongs to all finer anti-atoms -/

/-- The preorder of the pairs that are equal or differ at two indices at least, where the terms of
the first sequence increase. -/
private def Two (k : ℕ) (A C : P k) : Prop :=
  A = C ∨ (A.2 = C.2 ∧ (∀ j, A.1 j ≤ C.1 j) ∧ 2 ≤ (diff A C).card)

private theorem two_trans {k : ℕ} {A B C : P k} (h : Two k A B) (h' : Two k B C) : Two k A C := by
  rcases h with rfl | ⟨h1, h2, h3⟩
  · exact h'
  rcases h' with rfl | ⟨h1', h2', h3'⟩
  · exact Or.inr ⟨h1, h2, h3⟩
  refine Or.inr ⟨h1.trans h1', fun j ↦ (h2 j).trans (h2' j), h3.trans (Finset.card_le_card ?_)⟩
  intro j hj
  simp only [diff, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
  left
  have h4 : A.1 j ≠ B.1 j := hj.resolve_right fun h ↦ h (congrFun h1 j)
  exact ((lt_of_le_of_ne (h2 j) h4).trans_le (h2' j)).ne

private theorem two_sel {S : ℕ → Set ℕ} (hS : Sys 𝓤 S) {k : ℕ} {a c b : Fin k → ℕ}
    (h : Gen S a c b) {F : Finset (Fin k)} (hF : 2 ≤ F.card) :
    Two k (a, b) (sel F a c, b) := by
  refine Or.inr ⟨rfl, fun j ↦ ?_, by rwa [diff_sel hS h]⟩
  by_cases hj : j ∈ F
  · simp only [sel, hj, ite_true]
    exact (hS.lt _ _ (h.ac j)).le
  · simp [sel, hj]

/-- For a reflexive relation whose composition with itself has only the diagonal in common with the
preorder `Two`, there is a preorder of generic replacements that has only the diagonal in common
with the relation. -/
private theorem exists_step_two (h𝓤 : (𝓤 : Filter ℕ) ≤ cofinite) {k : ℕ}
    (G : P k → P k → Prop) (hG : ∀ A, G A A)
    (hT : ∀ A B C, G A B → G B C → Two k A C → A = C) : ∃ (S : ℕ → Set ℕ) (Y : Finset (Fin k)),
      Sys 𝓤 S ∧ Y.card ≤ 1 ∧ ∀ A C, Step S Y A C → G A C → A = C := by
  classical
  obtain ⟨Φ, S, hS, hΦ⟩ := exists_type h𝓤 G
  have hsmall {a c b : Fin k → ℕ} (hg : Gen S a c b) {F : Finset (Fin k)} {B : P k}
      (h1 : G (a, b) B) (h2 : G B (sel F a c, b)) : F.card ≤ 1 := by
    by_contra hcon
    have h3 := hT _ _ _ h1 h2 (two_sel hS hg (by omega))
    have h4 := diff_sel hS hg F
    rw [← h3, diff_self] at h4
    rw [← h4] at hcon
    simp at hcon
  have hone {F : Finset (Fin k)} (hF : Φ F) : F.card ≤ 1 := by
    obtain ⟨a, c, -, b, hg, -⟩ := exists_gen hS k
    exact hsmall hg (hG _) ((hΦ a c b hg F).mpr hF)
  obtain ⟨Y, hY, hYF⟩ : ∃ Y : Finset (Fin k), Y.card ≤ 1 ∧
      ∀ F, Φ F → Disjoint F Y → F = ∅ := by
    by_cases h : ∃ Y, Φ Y ∧ Y ≠ ∅
    · obtain ⟨Y, hY, hne⟩ := h
      refine ⟨Y, hone hY, fun F hF hdis ↦ ?_⟩
      obtain ⟨a, c, b, B, hg, h1, h2⟩ := exists_comp hS hΦ hF hY hdis
      have h3 := hsmall hg h1 h2
      rw [Finset.card_union_of_disjoint hdis] at h3
      have h4 := Finset.card_pos.mpr (Finset.ne_empty_iff_nonempty.mp hne)
      exact Finset.card_eq_zero.mp (by omega)
    · push Not at h
      exact ⟨∅, by simp, fun F hF _ ↦ h F hF⟩
  refine ⟨S, Y, hS, hY, ?_⟩
  rintro A C (h | ⟨a, c, b, F, hg, hF, rfl, rfl⟩) hGAC
  · exact h
  · refine eq_of_diff ?_
    rw [diff_sel hS hg, hYF F ((hΦ a c b hg F).mp hGAC) hF]

/-- There are a preorder and a quasi-uniformity that does not contain it, such that the preorder
belongs to every anti-atom containing the quasi-uniformity. -/
private theorem exists_preorder : ∃ (T : Set (X × X)) (𝒬 : Filter (X × X)),
    (∀ x, (x, x) ∈ T) ∧ (∀ x y z, (x, y) ∈ T → (y, z) ∈ T → (x, z) ∈ T) ∧
    IsQuasiUniformity 𝒬 ∧ T ∉ 𝒬 ∧
    ∀ 𝒜 ≤ 𝒬, IsAntiAtomQuasiUniformity 𝒜 → T ∈ 𝒜 := by
  have h𝓤 : (hyperfilter ℕ : Filter ℕ) ≤ cofinite := hyperfilter_le_cofinite
  let 𝒦 : Set (Set (X × X)) := steps (hyperfilter ℕ) fun _ ↦ 1
  have hTr (x : X) : (x, x) ∈ lift Two := ⟨x.1, x.2, x.2, rfl, Or.inl rfl⟩
  have hTt := lift_comp (R := Two) (R' := Two) fun k A B C ↦ two_trans
  refine ⟨lift Two, generate 𝒦, hTr, hTt, isQuasiUniformity_generate (fun K hK ↦ steps_refl hK)
    fun K hK ↦ ⟨K, hK, steps_trans hK⟩, fun h ↦ ?_, fun 𝒜 h𝒜 hA ↦ ?_⟩
  · have hle : large h𝓤 ≤ generate 𝒦 := le_generate_iff.mpr fun K hK ↦
      steps_large (fun k hk ↦ Nat.le_sqrt.mpr (by omega)) hK
    obtain ⟨k, A, C, h1, h2⟩ := exists_pair (hle h)
    rcases mem_lift.mp h2 with rfl | ⟨-, -, h3⟩
    · simp [diff_self] at h1
    · omega
  · by_contra hT
    have hQU : IsQuasiUniformity (𝒜 ⊓ 𝓟 (lift Two)) := by
      refine ⟨fun U hU x ↦ ?_, fun U hU ↦ ?_⟩
      · have h1 : (x, x) ∈ {p | p ∈ lift Two → p ∈ U} := hA.1.1 _ (mem_inf_principal.mp hU) x
        exact h1 (hTr x)
      obtain ⟨V, hV, h⟩ := hA.1.2 _ (mem_inf_principal.mp hU)
      exact ⟨V ∩ lift Two, inter_mem_inf hV (mem_principal_self _), fun x y z hxy hyz ↦
        h x y z hxy.1 hyz.1 (hTt x y z hxy.2 hyz.2)⟩
    have hΔ : {p : X × X | p.1 = p.2} ∈ 𝒜 ⊓ 𝓟 (lift Two) := by
      by_contra hcon
      have := hA.2.2 _ hQU (fun U hU ↦ mem_inf_of_left hU) hcon
      exact hT (this ▸ mem_inf_of_right (mem_principal_self _))
    obtain ⟨G, hG, hGG⟩ := hA.1.2 _ (mem_inf_principal.mp hΔ)
    choose S Y hS hY hSY using fun k ↦ exists_step_two h𝓤
      (fun A C : P k ↦ ((⟨k, A⟩, ⟨k, C⟩) : X × X) ∈ G) (fun A ↦ hA.1.1 G hG _)
      fun A B C h h' h2 ↦ eq_of_heq (Sigma.mk.inj (hGG _ _ _ h h' (mem_lift.mpr h2))).2
    have hK : lift (fun k ↦ Step (S k) (Y k)) ∈ 𝒜 :=
      h𝒜 (GenerateSets.basic ⟨S, Y, hS, hY, rfl⟩)
    refine hA.2.1 (mem_of_superset (inter_mem hG hK) ?_)
    rintro _ ⟨hp, ⟨k, A, C, rfl, hAC⟩⟩
    exact congrArg (Sigma.mk k) (hSY k A C hAC hp)

/-- Not every quasi-uniformity is an infimum of anti-atoms. -/
public theorem op3470 : ¬ KunziEveryQuasiUniformityInfOfAntiAtoms := by
  intro H
  obtain ⟨T, 𝒬, hr, ht, h𝒬, hT, h⟩ := exists_preorder
  obtain ⟨𝒜, h1, h2, h3⟩ := H X 𝒬 h𝒬
  refine hT (h3 (𝓟 T) ⟨fun U hU x ↦ hU (hr x), fun U hU ↦ ⟨T, mem_principal_self T,
    fun x y z hxy hyz ↦ hU (ht x y z hxy hyz)⟩⟩ (fun ℛ hℛ ↦ ?_) (mem_principal_self T))
  exact le_principal_iff.mpr (h ℛ (h2 ℛ hℛ) (h1 ℛ hℛ))

/-- A maximal quasi-uniformity among those that do not contain a given preorder need not be an
anti-atom. -/
public theorem op4547 : ¬ KunziMaximalQuasiUniformityOmittingPreorderIsAntiAtom := by
  intro H
  obtain ⟨T, 𝒬, hr, ht, h𝒬, hT, h⟩ := exists_preorder
  obtain ⟨𝒜, h𝒜, h1, h2, h3⟩ := exists_maximal h𝒬 hT
  exact h2 (h 𝒜 h𝒜 (H X T hr ht 𝒜 h1 h2 fun ℛ hℛ hle hTℛ ↦ h3 ℛ hℛ hle hTℛ))

end TopologyByExample.OpenProblems.Resolved.QuasiUniform
