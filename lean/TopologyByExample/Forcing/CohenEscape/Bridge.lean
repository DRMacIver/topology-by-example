/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Spaces.PoolBounds

/-!
# From finite positive observations to escape on stationary sets

Encode a table by the countable ordinals representing pairs of queries
and answers in its graph. On a club depending on the table, every query
below a stage has its graph code below that stage. At these stages the
finite observations give exactly the requested output, even though the
answers themselves have no prescribed ordinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.CohenEscape

open LabelledLadders TransitiveModel Set Order Filter
open scoped Cardinal

private abbrev Query := Finset I × ℕ
private abbrev Code := Query × (I × ℕ × ℕ) ↪ I

private theorem has_code : Nonempty Code := by
  change #(Query × (I × ℕ × ℕ)) ≤ #I
  simp only [Query, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.mk_finset_of_infinite I, Cardinal.aleph0_mul_aleph0, Cardinal.mk_mul_aleph0_eq,
    Cardinal.mul_eq_self (Cardinal.aleph0_le_mk I), le_refl]

private theorem cof_ne : Order.cof I ≠ ℵ₀ := by
  simpa only [I, OrdinalCombinatorics.OmegaOne, RudinDowker.cof_index,
    Nat.cast_zero, zero_add] using Cardinal.aleph0_lt_aleph_one.ne'

private theorem closed_queries (y : Query → I) :
    ∃ C : Set I, IsClub C ∧ ∀ a ∈ C, ∀ q : Query, (∀ i ∈ q.1, i < a) → y q < a := by
  classical
  let D (b : I) : Set I :=
    ⋂ q : Finset (Iic b) × ℕ, Ioi (y (q.1.map (Function.Embedding.subtype _), q.2))
  have hd (b : I) : IsClub (D b) := by
    obtain ⟨c, hc⟩ := exists_gt b
    have : Countable (Iic b) := ((to_countable (Iio c)).mono (Iic_subset_Iio.mpr hc)).to_subtype
    exact IsClub.iInter_of_countable cof_ne fun _ ↦ isClub_Ioi _
  refine ⟨_, (IsClub.diag cof_ne hd).inter_Ioi ⊥, ?_⟩
  rintro a ⟨ha, ha₀⟩ ⟨s, n⟩ hs
  let b := s.sup id
  have hb : b < a := (Finset.sup_lt_iff ha₀).mpr hs
  have hsub : ∀ i ∈ s, i ∈ Iic b := fun i hi ↦ Finset.le_sup (f := id) hi
  have h := mem_iInter.mp (ha b hb) (s.subtype (· ∈ Iic b), n)
  change y ((s.subtype (· ∈ Iic b)).map (Function.Embedding.subtype _), n) < a at h
  rw [Finset.subtype_map_of_mem hsub] at h
  exact h

/-- The countable ordinal in the universe of sets which corresponds to `a`. -/
@[expose] def level (a : I) : ZFSet.{0} := (toZFSetOrderIso _ a).val

private theorem aleph_one :
    aleph1In univ = (Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)).toZFSet := by
  rw [aleph1In_univ, Nat.cast_zero, zero_add]

theorem level_mem (a : I) : level a ∈ aleph1In univ := by
  rw [aleph_one]
  exact (toZFSetOrderIso _ a).property

theorem exists_level {x : ZFSet.{0}} (hx : x ∈ aleph1In univ) : ∃ i : I, level i = x := by
  rw [aleph_one] at hx
  exact exists_toZFSetOrderIso_eq hx

theorem level_lt {a b : I} : level a ∈ level b ↔ a < b :=
  toZFSetOrderIso_mem_iff

theorem level_inj : Function.Injective level :=
  fun _ _ h ↦ toZFSetOrderIso_injective h

private theorem closed_levels {b : ZFSet.{0}}
    (hb : ZFSet.IsFunc (aleph1In univ) (aleph1In univ) b) :
    ∃ C : Set I, IsClub C ∧ ∀ a ∈ C, ∀ i ∈ level a, apply b i ∈ level a := by
  choose f hf using fun i : I ↦ exists_level (apply_mem_codomain hb (level_mem i))
  refine ⟨_, IsClub.diag cof_ne (fun i ↦ isClub_Ioi (f i)), ?_⟩
  intro a ha x hx
  obtain ⟨i, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive _ (level_mem a) hx)
  rw [← hf]
  exact level_lt.mpr (ha i (level_lt.mp hx))

private def branch (e : Code) (t : Table) : ZFSet.{0} :=
  ZFSet.range fun q : Query ↦ level (e (q, t q))

private theorem branch_subset (e : Code) (t : Table) : branch e t ⊆ aleph1In univ := by
  intro i hi
  obtain ⟨q, rfl⟩ := ZFSet.mem_range.mp hi
  exact level_mem _

private structure Observation (T : I → Table → ℕ → ℕ) where
  a : I
  n : ℕ
  t : Table
  s : Finset Query
  determines : ∀ u : Table, (∀ q ∈ s, u q = t q) → T a u n = T a t n

private def tests (e : Code) (T : I → Table → ℕ → ℕ) : ZFSet.{0} :=
  ZFSet.range fun r : Observation T ↦ ZFSet.pair (level r.a)
    (ZFSet.pair (zfNat r.n) (ZFSet.pair (zfNat (T r.a r.t r.n))
      (ZFSet.range fun q : r.s ↦ level (e (q.val, r.t q.val)))))

variable {T : I → Table → ℕ → ℕ} {t : Table} {a : I}

private theorem offers_total {e : Code}
    (hr : ∀ m, ReadsBelow a (fun u ↦ T a u m))
    (hc : ∀ q : Query, (∀ i ∈ q.1, i < a) → e (q, t q) < a) :
    ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers (tests e T) (branch e t) (level a) n k := by
  intro n hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s, hs, hd⟩ := hr m t
  let f (q : s) := level (e (q.val, t q.val))
  refine ⟨_, zfNat_mem_omega (T a t m), ZFSet.range f, ?_, ?_, ?_,
    ZFSet.mem_range.mpr ⟨⟨a, m, t, s, hd⟩, rfl⟩⟩
  · exact (finite_range f).subset fun _ h ↦ ZFSet.mem_range.mp h
  · intro i hi
    obtain ⟨q, rfl⟩ := ZFSet.mem_range.mp hi
    exact level_lt.mpr (hc q.val (hs q.val q.property))
  · intro i hi
    obtain ⟨q, rfl⟩ := ZFSet.mem_range.mp hi
    exact ZFSet.mem_range.mpr ⟨q.val, rfl⟩

private theorem offers_value {e : Code} {n : ℕ} {k : ZFSet.{0}}
    (h : Offers (tests e T) (branch e t) (level a) (zfNat n) k) :
    k = zfNat (T a t n) := by
  obtain ⟨s, _, _, hsub, hr⟩ := h
  obtain ⟨r, he⟩ := ZFSet.mem_range.mp hr
  obtain ⟨ha, hn, hk, hs⟩ := (show level r.a = level a ∧ zfNat.{0} r.n = zfNat n ∧
      zfNat (T r.a r.t r.n) = k ∧
      (ZFSet.range fun q : r.s ↦ level (e (q.val, r.t q.val))) = s from by
    simpa only [ZFSet.pair_inj] using he)
  have ht : T r.a t r.n = T r.a r.t r.n := by
    apply r.determines
    intro q hq
    have hq' : level (e (q, r.t q)) ∈ s :=
      hs ▸ ZFSet.mem_range.mpr ⟨⟨q, hq⟩, rfl⟩
    obtain ⟨p, hp⟩ := ZFSet.mem_range.mp (hsub hq')
    obtain ⟨rfl, hval⟩ := Prod.mk.inj (e.injective (level_inj hp))
    exact hval
  rw [← hk, ← ht, level_inj ha, zfNat_injective hn]

/-- The finite positive test principle in the full universe implies stationary
escape for the ordinal-valued tables of the finite-pool construction. -/
theorem stationaryEscape (h : EscapeIn (Set.univ : Set ZFSet.{0})) : StationaryEscape := by
  intro S hS T hT
  obtain ⟨e⟩ := has_code
  obtain ⟨g, hg, he⟩ := h (tests e T) (mem_univ _)
  have hgf := ((mem_funsIn (M := univ) aleph1In_mem omegaFunsIn_mem).mp hg).2
  choose v hv using fun (a : I) (n : ℕ) ↦ mem_omega_iff.mp
    (apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hgf (level_mem a))).2
      (zfNat_mem_omega n))
  refine ⟨v, fun t C hC ↦ ?_⟩
  obtain ⟨b, _, hb, hesc⟩ := he (branch e t) (mem_univ _) (branch_subset e t)
  obtain ⟨D, hd, hD⟩ := closed_levels hb
  obtain ⟨E, hf, hE⟩ := closed_queries fun q ↦ e (q, t q)
  obtain ⟨a, ha, hac, had, hae⟩ := hS (hC.inter cof_ne (hd.inter cof_ne hf))
  refine ⟨a, ⟨ha, fun hle ↦ ?_⟩, hac⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp hle
  obtain ⟨n, hn, hnN, k, _, hk, hlt⟩ := hesc _ (level_mem a) (hD a had)
    (offers_total (e := e) (t := t) (hT a ha) (hE a hae)) _ (zfNat_mem_omega N)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  rw [offers_value hk, hv, zfNat_mem_iff] at hlt
  exact hlt.not_ge (hN m (le_of_not_gt fun hmn ↦ hnN (zfNat_mem_iff.mpr hmn)))

end TopologyByExample.Forcing.CohenEscape
