/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Ideals
public import TopologyByExample.Forcing.RandomTrees.Small
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The ideal of a forced Souslin relation

Let a ccc poset be represented by sets of positive measure, and let the condition `p₀` force a
relation on `ω₁` to be a transitive Souslin relation. The ideal of the relation consists of the
countable sets `x` in the model such that, for each point `α`, the condition `p₀` forces that only
finitely many members of `x` are related to `α`.

This ideal is directed modulo finite sets for countable subfamilies. The predecessors of all points
below a countable ordinal `δ` are those of countably many points `c k`. If `x n` are members of the
ideal below `δ`, then a finite set can be removed from `x n` such that with probability at least
`1 - 2⁻ⁿ` no member of the rest is related to `c k`, for all `k < n`. By the lemma of Borel and
Cantelli the union of these sets belongs to the ideal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel FilterMiller

/-- The countable sets in `M` of which `p₀` forces that only finitely many members are related to
any given point. -/
@[expose] noncomputable def treeIdeal {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (p₀ E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ IsCountableIn M x ∧ ∀ α ∈ aleph1In M, FinBelow P p₀ E x α)
    (powersetIn M (aleph1In M))

section Basic

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {p₀ E x : ZFSet.{u}}

theorem mem_treeIdeal : x ∈ treeIdeal P p₀ E ↔ x ∈ M ∧ x ⊆ aleph1In M ∧ IsCountableIn M x ∧
    ∀ α ∈ aleph1In M, FinBelow P p₀ E x α := by
  rw [treeIdeal, ZFSet.mem_sep, mem_powersetIn aleph1In_mem, and_assoc]

theorem treeIdeal_mem (hp : p₀ ∈ M) (hE : E ∈ M) : treeIdeal P p₀ E ∈ M := by
  have h1 := definable1_isCountableIn (M := M)
  have h2 := definable2_finBelow (P := P) hp hE
  have hW : aleph1In M ∈ M := aleph1In_mem
  exact sep_mem_of_definable (by zfdef [h1, h2]) (powersetIn_mem hW)

theorem FinBelow.of_finite {α : ZFSet.{u}} (hx : x ∈ b3FinSubsetsIn M (aleph1In M)) :
    FinBelow P p₀ E x α := fun q hq _ ↦ ⟨q, hq, .refl hq, x, hx, fun _ h h' ↦ (h' h).elim⟩

/-- Finite unions of finite sets are finite sets of the model. -/
theorem finSubsets_union {X d e : ZFSet.{u}} (hX : X ∈ M) (hd : d ∈ b3FinSubsetsIn M X)
    (he : e ∈ b3FinSubsetsIn M X) : d ∪ e ∈ b3FinSubsetsIn M X := by
  obtain ⟨h1, h2⟩ := (mem_finSubsetsIn_iff hX).mp hd
  obtain ⟨h3, h4⟩ := (mem_finSubsetsIn_iff hX).mp he
  exact (mem_finSubsetsIn_iff hX).mpr ⟨fun a ha ↦ (ZFSet.mem_union.mp ha).elim (h1 ·) (h3 ·),
    (h2.union h4).subset fun a ha ↦ ZFSet.mem_union.mp ha⟩

theorem FinBelow.union {y α : ZFSet.{u}} (h : FinBelow P p₀ E x α) (h' : FinBelow P p₀ E y α) :
    FinBelow P p₀ E (x ∪ y) α := fun q hq hqp ↦ by
  obtain ⟨r, hr, hrq, d, hd, h1⟩ := h q hq hqp
  obtain ⟨s, hs, hsr, e, he, h2⟩ := h' r hr (hrq.trans hqp)
  refine ⟨s, hs, hsr.trans hrq, d ∪ e, finSubsets_union aleph1In_mem hd he,
    fun β hβ hn t ht hts ↦ ?_⟩
  rcases ZFSet.mem_union.mp hβ with hβ | hβ
  · exact h1 β hβ (fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))) t ht (hts.trans hsr)
  · exact h2 β hβ (fun h ↦ hn (ZFSet.mem_union.mpr (.inr h))) t ht hts

/-- The values of a function in terms of its graph. -/
theorem pair_mem_iff_apply {X Y f a w : ZFSet.{u}} (hf : ZFSet.IsFunc X Y f) (ha : a ∈ X) :
    ZFSet.pair a w ∈ f ↔ w = apply f a := by
  have hi := isFunction_of_isFunc hf
  constructor
  · exact fun h ↦ (apply_eq_of_mem hi h).symm
  · rintro rfl
    exact pair_apply_mem hi ((dom_eq_of_isFunc hf).symm ▸ ha)

theorem apply_mem_of_isFunc {X Y f a : ZFSet.{u}} (hf : ZFSet.IsFunc X Y f) (ha : a ∈ X) :
    apply f a ∈ Y :=
  (ZFSet.pair_mem_prod.mp (hf.1 ((pair_mem_iff_apply hf ha).mpr rfl))).2

end Basic

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p₀ E δ γ : ZFSet.{u}}

/-- All points are forced to have the same predecessors below `δ` as some point below a countable
ordinal. -/
theorem exists_types_below (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P)
    (hδ : δ ∈ aleph1In M.carrier) :
    ∃ γ ∈ aleph1In M.carrier, ∅ ∈ γ ∧ δ ⊆ γ ∧ ∀ b ∈ aleph1In M.carrier, ∀ p, P.Le p p₀ →
      ∃ i ∈ γ, ∃ q, P.Le q p ∧ Same P E δ i b q := by
  have ho := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨I, hI, hIc, hIW, h⟩ := h₀.exists_types hP hδ
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI hIW hIc
  have hδ' := isLimitOrdinal_aleph1In.2.2 δ hδ
  refine ⟨β ∪ insert δ δ, union_mem_of_isOrdinal ho hβ hδ', ZFSet.mem_union.mpr (.inr ?_),
    fun a ha ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _ ha)), fun b hbW p hp ↦ ?_⟩
  · rcases (ho.mem (omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero)).mem_trichotomous
      (ho.mem hδ) with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (ZFSet.notMem_empty _ h).elim]
  · have hself (h : b ∈ insert δ δ) : ∃ i ∈ β ∪ insert δ δ, ∃ q, P.Le q p ∧ Same P E δ i b q :=
      ⟨b, ZFSet.mem_union.mpr (.inr h), p, .refl hp.mem_left, hp.mem_left,
        fun _ _ _ _ _ ↦ Iff.rfl⟩
    rcases (ho.mem hδ).mem_trichotomous (ho.mem hbW) with h' | rfl | h'
    · obtain ⟨i, hi, q, hq⟩ := h b hbW h' p hp
      exact ⟨i, ZFSet.mem_union.mpr (.inl (hb i hi)), q, hq⟩
    · exact hself (ZFSet.mem_insert _ _)
    · exact hself (ZFSet.mem_insert_of_mem _ h')

/-- **Unions in the ideal.** Let `z n` be members of the ideal below `δ`, and let the points `c k`
represent all points as far as predecessors below `δ` are concerned. If the sets `z n` are small
for `c k` whenever `k < n`, then every set of the model contained in their union belongs to the
ideal. -/
theorem mem_treeIdeal_of_small (h₀ : IsForcedTransitive M P p₀ E) (hδ : δ ∈ aleph1In M.carrier)
    (hγW : γ ∈ aleph1In M.carrier)
    (hγ : ∀ b ∈ aleph1In M.carrier, ∀ p, P.Le p p₀ → ∃ i ∈ γ, ∃ q, P.Le q p ∧ Same P E δ i b q)
    {c : ℕ → ZFSet.{u}} (hc : ∀ i ∈ γ, ∃ k, c k = i) {Z : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    {z : ℕ → ZFSet.{u}} (hz : ∀ n, z n ∈ M.carrier)
    (hZz : ∀ n w, ZFSet.pair (zfNat n) w ∈ Z ↔ w = z n) (hzδ : ∀ n, z n ⊆ δ)
    (hfin : ∀ n, ∀ α ∈ aleph1In M.carrier, FinBelow P p₀ E (z n) α)
    (hs : ∀ n k, k < n → Small m p₀ E (z n) (c k) n) {y : ZFSet.{u}} (hy : y ∈ M.carrier)
    (hyz : ∀ β ∈ y, ∃ n, β ∈ z n) : y ∈ treeIdeal P p₀ E := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hyδ : y ⊆ δ := fun β hβ ↦ let ⟨n, h⟩ := hyz β hβ; hzδ n h
  refine mem_treeIdeal.mpr ⟨hy, fun β hβ ↦ isOrdinal_aleph1In.isTransitive _ hδ (hyδ hβ),
    isCountableIn_of_subset hy (trans hW hδ) hyδ (isCountableIn_of_mem_aleph1In hδ),
    fun α hα q hq hqp ↦ ?_⟩
  -- finitely many of the sets
  have hfirst (j : ℕ) (r : ZFSet.{u}) (hr : P.Le r p₀) : ∃ s, P.Le s r ∧
      ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), ∀ n < j, ∀ β ∈ z n, β ∉ e →
        ∀ t ∈ P.P, P.Le t s → ZFSet.pair t (ZFSet.pair β α) ∉ E := by
    induction j with
    | zero => exact ⟨r, .refl hr.mem_left, ∅, (mem_finSubsetsIn_iff hW).mpr
        ⟨ZFSet.empty_subset _, by simp⟩, by simp⟩
    | succ j ih =>
      obtain ⟨s, hsr, d, hd, h1⟩ := ih
      obtain ⟨s', hs', hss, e, he, h2⟩ := hfin j α hα s hsr.mem_left (hsr.trans hr)
      refine ⟨s', hss.trans hsr, d ∪ e, finSubsets_union hW hd he, fun n hn β hβ hne t ht hts ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
      · exact h1 n hn β hβ (fun h ↦ hne (ZFSet.mem_union.mpr (.inl h))) t ht (hts.trans hss)
      · exact h2 β hβ (fun h ↦ hne (ZFSet.mem_union.mpr (.inr h))) t ht hts
  obtain ⟨i, hi, q', hq', hsame⟩ := hγ α hα q hqp
  obtain ⟨k, rfl⟩ := hc i hi
  obtain ⟨r, hrq, j, hj⟩ := exists_forall_not_hit h₀.regular h₀.mem_P h₀.mem hZ hz hZz
    (trans (trans hW hγW) hi) (k := k + 1) (fun n hn ↦ hs n k (by omega)) (hq'.trans hqp)
  obtain ⟨s, hsr, e, he, h⟩ := hfirst j r (hrq.trans (hq'.trans hqp))
  refine ⟨s, hsr.mem_left, hsr.trans (hrq.trans hq'), e, he, fun β hβ hβe t ht hts hE ↦ ?_⟩
  obtain ⟨n, hn⟩ := hyz β hβ
  by_cases hnj : n < j
  · exact h n hnj β hn hβe t ht hts hE
  · have htr := hts.trans hsr
    exact hj n (by omega) t htr ⟨β, hn, (hsame.2 t ht (htr.trans hrq) β (hzδ n hn)).mpr hE⟩

/-- **The ideal is directed.** -/
theorem isDirectedIdeal_treeIdeal (m : MeasureRep.{u, v} M.carrier P)
    (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P) :
    IsDirectedIdeal M.carrier (aleph1In M.carrier) (treeIdeal P p₀ E) where
  base_mem := aleph1In_mem
  mem := treeIdeal_mem (trans P.P_mem h₀.mem_P) h₀.mem
  subset x hx := (mem_treeIdeal.mp hx).2.1
  countable x hx := (mem_treeIdeal.mp hx).2.2.1
  finite e he := by
    obtain ⟨h1, h2⟩ := (mem_finSubsetsIn_iff aleph1In_mem).mp he
    have heM := trans (b3FinSubsetsIn_mem aleph1In_mem) he
    exact mem_treeIdeal.mpr ⟨heM, h1, CccPrecaliber.isCountableIn_of_finite heM h2,
      fun _ _ ↦ .of_finite he⟩
  down x hx y hy hyx := by
    obtain ⟨h1, h2, h3, h4⟩ := mem_treeIdeal.mp hx
    exact mem_treeIdeal.mpr ⟨hy, fun _ h ↦ h2 (hyx h), isCountableIn_of_subset hy h1 hyx h3,
      fun α hα ↦ (h4 α hα).mono hyx⟩
  union x hx y hy := by
    obtain ⟨h1, h2, h3, h4⟩ := mem_treeIdeal.mp hx
    obtain ⟨h1', h2', h3', h4'⟩ := mem_treeIdeal.mp hy
    exact mem_treeIdeal.mpr ⟨union_mem h1 h1',
      fun a ha ↦ (ZFSet.mem_union.mp ha).elim (h2 ·) (h2' ·),
      isCountableIn_union h1 h1' h3 h3', fun α hα ↦ (h4 α hα).union (h4' α hα)⟩
  directed C hC hCI hCc := by
    classical
    have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hF := b3FinSubsetsIn_mem hW
    have hempty : ∅ ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier) :=
      (mem_finSubsetsIn_iff hW).mpr ⟨ZFSet.empty_subset _, by simp⟩
    rcases (isCountableIn_iff_empty_or_surj hC).mp hCc with rfl | ⟨f, hf, hff, hfs⟩
    · refine ⟨∅, mem_treeIdeal.mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
        fun _ _ ↦ .of_finite hempty⟩, fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
    have hCm (x : ZFSet.{u}) (hx : x ∈ C) := mem_treeIdeal.mp (hCI hx)
    obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (sUnion_mem hC) (fun a ha ↦ by
      obtain ⟨x, hx, ha⟩ := ZFSet.mem_sUnion.mp ha
      exact (hCm x hx).2.1 ha) (isCountableIn_sUnion_of_isCountableIn hC hCc
        fun x hx ↦ (hCm x hx).2.2.1)
    obtain ⟨γ, hγW, h0γ, -, hγ⟩ := exists_types_below h₀ hP hδ
    obtain ⟨c, hc, hcf, hcp, hcu, hcs⟩ := CreatureQSet.exists_enumeration hγW h0γ
    -- the next set: remove a finite set from `x n`
    let R (n w : ZFSet.{u}) := ∀ x ∈ C, ZFSet.pair n x ∈ f → w ⊆ x ∧
      (∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), ∀ β ∈ x, β ∈ w ∨ β ∈ e) ∧
        ∀ k ∈ n, ∀ a ∈ aleph1In M.carrier, ZFSet.pair k a ∈ c → Small m p₀ E w a (de ℕ n)
    have hsm := definable3_small m h₀.mem_P h₀.mem
    have hR : Definable2 M.carrier R := by
      unfold R
      generalize b3FinSubsetsIn M.carrier (aleph1In M.carrier) = F at *
      zfdef [hsm]
    obtain ⟨Z, hZ, hZf, hZR⟩ := exists_selector_of_definable hω (powersetIn_mem hW) hR
      fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hxC := apply_mem_of_isFunc hff hn
        obtain ⟨hx, hxW, -, hxf⟩ := hCm _ hxC
        have hstep (j : ℕ) : ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), ∀ k < j,
            Small m p₀ E (apply f (zfNat n) \ e) (apply c (zfNat k)) n := by
          induction j with
          | zero => exact ⟨∅, hempty, by simp⟩
          | succ j ih =>
            obtain ⟨d, hd, h1⟩ := ih
            have hcj := isOrdinal_aleph1In.isTransitive _ hγW
              (apply_mem_of_isFunc hcf (zfNat_mem_omega j))
            obtain ⟨e, he, h2⟩ := (hxf _ hcj).exists_small (m := m) h₀.mem_P h₀.mem hx
              (trans hW hcj) n
            refine ⟨d ∪ e, finSubsets_union hW hd he, fun k hk ↦ ?_⟩
            have hsub {d' : ZFSet.{u}} (h : d' ⊆ d ∪ e) :
                apply f (zfNat n) \ (d ∪ e) ⊆ apply f (zfNat n) \ d' := fun a ha ↦ by
              obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp ha
              exact ZFSet.mem_sdiff.mpr ⟨h1, fun h' ↦ h2 (h h')⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
            · exact (h1 k hk).mono (hsub fun a ha ↦ ZFSet.mem_union.mpr (.inl ha))
            · exact h2.mono (hsub fun a ha ↦ ZFSet.mem_union.mpr (.inr ha))
        obtain ⟨e, he, h⟩ := hstep n
        refine ⟨apply f (zfNat n) \ e, (mem_powersetIn hW).mpr
          ⟨sdiff_mem hx (trans hF he), fun a ha ↦ hxW (ZFSet.mem_sdiff.mp ha).1⟩,
            fun x _ hnx ↦ ?_⟩
        obtain rfl := (pair_mem_iff_apply hff hn).mp hnx
        refine ⟨fun a ha ↦ (ZFSet.mem_sdiff.mp ha).1, ⟨e, he, fun β hβ ↦ ?_⟩,
          fun k hk a _ hka ↦ ?_⟩
        · by_cases h : β ∈ e
          exacts [.inr h, .inl (ZFSet.mem_sdiff.mpr ⟨hβ, h⟩)]
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hk)
          obtain rfl := hcu hka
          have : de ℕ (zfNat.{u} n) = n := nt_zfNat n
          exact this.symm ▸ h k (zfNat_mem_iff.mp hk)
    let z (n : ℕ) := apply Z (zfNat n)
    have hzm (n : ℕ) := (mem_powersetIn hW).mp (apply_mem_of_isFunc hZf (zfNat_mem_omega n))
    have hzx (n : ℕ) := hZR _ (zfNat_mem_omega n) _ (apply_mem_of_isFunc hff (zfNat_mem_omega n))
      ((pair_mem_iff_apply hff (zfNat_mem_omega n)).mpr rfl)
    refine ⟨ZFSet.sUnion (ran Z), mem_treeIdeal_of_small (m := m) h₀ hδ hγW hγ
      (c := fun k ↦ apply c (zfNat k)) hcs hZ (z := z) (fun n ↦ (hzm n).1)
      (fun n w ↦ pair_mem_iff_apply hZf (zfNat_mem_omega n)) (fun n a ha ↦ ?_)
      (fun n α hα ↦ ?_) (fun n k hk ↦ ?_) (sUnion_mem (ran_mem hZ)) (fun β hβ ↦ ?_),
      fun x hx ↦ ?_⟩
    · exact hb a (ZFSet.mem_sUnion.mpr
        ⟨_, apply_mem_of_isFunc hff (zfNat_mem_omega n), (hzx n).1 ha⟩)
    · exact ((hCm _ (apply_mem_of_isFunc hff (zfNat_mem_omega n))).2.2.2 α hα).mono (hzx n).1
    · have h : de ℕ (zfNat.{u} n) = n := nt_zfNat n
      have h' : Small m p₀ E (z n) (apply c (zfNat k)) (de ℕ (zfNat.{u} n)) :=
        (hzx n).2.2 _ (zfNat_mem_iff.mpr hk) _ (isOrdinal_aleph1In.isTransitive _ hγW
          (apply_mem_of_isFunc hcf (zfNat_mem_omega k))) (hcp k)
      rwa [h] at h'
    · obtain ⟨w, hw, hβ⟩ := ZFSet.mem_sUnion.mp hβ
      obtain ⟨n, hn⟩ := mem_ran.mp hw
      have hnω := (ZFSet.pair_mem_prod.mp (hZf.1 hn)).1
      obtain rfl := (pair_mem_iff_apply hZf hnω).mp hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnω
      exact ⟨n, hβ⟩
    · obtain ⟨n, hn, hnx⟩ := hfs x hx
      obtain rfl := (pair_mem_iff_apply hff hn).mp hnx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨-, ⟨e, he, h⟩, -⟩ := hzx n
      refine ((mem_finSubsetsIn_iff hW).mp he).2.subset fun a ha ↦ (h a ha.1).resolve_left
        fun h ↦ ha.2 (ZFSet.mem_sUnion.mpr ⟨z n, mem_ran.mpr ⟨_, (pair_mem_iff_apply hZf
          (zfNat_mem_omega n)).mpr rfl⟩, h⟩)

end TopologyByExample.Forcing.RandomTrees
