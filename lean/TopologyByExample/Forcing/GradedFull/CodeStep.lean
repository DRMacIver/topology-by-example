/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Tuples
public import TopologyByExample.Forcing.BoundedQSet.Fusion
public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The extension step for graded finite sets

Let `D` be a table which enters coding conditions with graded finite sets. For a condition `p` of
the countable submodel `N`, free on a finite set `F`, we consider the graded sets `(x, i, z, E)`
such that for all values on the numbers up to `x` there is an extension of `p` with these values,
free on the final segment from `z` on of the row `i` of the tower and on `F`, all of whose
extensions defined on `F` enter the table with an improvement of `(x, i, z, E)`. These graded sets
meet all rows, so that one of them is a hit. The corresponding extensions in `N` give the step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing PartitionTight

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The set `u` is the given graded set, as a bounded formula. -/
def IsTup (u x i z E : ZFSet.{u}) : Prop :=
  ∃ y ∈ ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (finSets V)),
    ∃ y' ∈ ZFSet.prod ZFSet.omega (finSets V),
      u = ZFSet.pair x y ∧ y = ZFSet.pair i y' ∧ y' = ZFSet.pair z E

/-- All extensions of `r` with the values `v` on `F` enter the table `D` with an improvement of
the graded set `(x, i, z, E)`. -/
def Corn (C B e D F x i z E r v : ZFSet.{u}) : Prop :=
  ∃ a ∈ C, ∃ u ∈ graded V, ∃ x' ∈ ZFSet.omega.{u}, ∃ i' ∈ aleph1In V, ∃ z' ∈ ZFSet.omega.{u},
    ∃ E' ∈ finSets V, IsTup V u x' i' z' E' ∧ ZFSet.pair a u ∈ D ∧ x ⊆ x' ∧ E' ⊆ E ∧
      Below B i z i' z' ∧ ∀ s ∈ C, s ⊆ r →
        (∀ k ∈ F, ¬Free e s k ∧ (k ∈ v ↔ Has e s k (zfNat 1))) → s ⊆ a

/-- The condition `r` serves for the graded set `(x, i, z, E)` and the values `w`. -/
def Serves (C A B e D F l p x i z E w r : ZFSet.{u}) : Prop :=
  r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧ (Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e r k) ∧
    (∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → Free e r k) ∧
    (∀ k ∈ ZFSet.omega.{u}, k ⊆ x → k ∉ F → Free e p k → Follows e r w k) ∧
    ∀ v ∈ b3FinSubsetsIn V ZFSet.omega, v ⊆ F → Corn V C B e D F x i z E r v

/-- The graded sets for which there are conditions for all values. -/
noncomputable def served (C A B e D F l p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u},
    ∃ E ∈ finSets V, IsTup V u x i z E ∧ ∀ w ∈ b3FinSubsetsIn V ZFSet.omega, (∀ k ∈ w, k ⊆ x) →
      ∃ r ∈ C, Serves V C A B e D F l p x i z E w r) (graded V)

variable {V} {B A e Y T D F l p r x i z E c w u θ N : ZFSet.{u}}

theorem IsTup.eq (h : IsTup V u x i z E) : u = Tup x i z E := by
  obtain ⟨_, -, _, -, h, rfl, rfl⟩ := h
  exact h

theorem isTup (hi : i ∈ aleph1In V) (hz : z ∈ ZFSet.omega) (hE : E ∈ finSets V) :
    IsTup V (Tup x i z E) x i z E :=
  ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hz, hE⟩⟩, _,
    ZFSet.pair_mem_prod.mpr ⟨hz, hE⟩, rfl, rfl, rfl⟩

/-- A condition for a graded set serves for all graded sets which it improves. -/
theorem Serves.mono {C i' z' E' : ZFSet.{u}} (h : Serves V C A B e D F l p x i z E w r)
    (hb : Below B i' z' i z) (hE : E ⊆ E') : Serves V C A B e D F l p x i' z' E' w r := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  refine ⟨h1, h2, h3, fun k hk hz hB ↦ ?_, h5, fun v hv hvF ↦ ?_⟩
  · obtain ⟨g, g'⟩ := hb k hk hz hB
    exact h4 k hk g g'
  · obtain ⟨a, ha, u, hu, x₁, hx₁, i₁, hi₁, z₁, hz₁, E₁, hE₁, g1, g2, g3, g4, g5, g6⟩ := h6 v hv hvF
    exact ⟨a, ha, u, hu, x₁, hx₁, i₁, hi₁, z₁, hz₁, E₁, hE₁, g1, g2, g3, fun _ h ↦ hE (g4 h),
      hb.trans g5, g6⟩

/-- A table of coding conditions with graded sets. -/
def CodeTable (V : Set ZFSet.{u}) [TransitiveModel V] (T C D : ZFSet.{u}) : Prop :=
  ∀ r ∈ C, ∀ m ∈ rows V, ∃ i ∈ graded V, ZFSet.pair m i ∈ rel V T ∧ ∃ a ∈ C, a ⊆ r ∧
    ZFSet.pair a i ∈ D

theorem finSubsets_omega : w ∈ b3FinSubsetsIn V ZFSet.omega ↔
    w ⊆ ZFSet.omega ∧ {x | x ∈ w}.Finite := mem_finSubsetsIn_iff omega_mem

section Step

variable (S : Setting V B A e Y)

include S

/-- For fixed values there is a graded set in the given row with a condition which serves. -/
private theorem serves_one (hT : CodeTable V T (Cnd V B A e Y) D) (hp : p ∈ Cnd V B A e Y)
    (hF : F ∈ V) {m₀ : ℕ} (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e p k) (hl : l ∈ aleph1In V)
    (m : ℕ) (hc : c ∈ codes V) (hw : w ∈ V) :
    ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega, ∃ E ∈ finSets V, Miss V T c E ∧
      ∃ r ∈ Cnd V B A e Y, Serves V (Cnd V B A e Y) A B e D F l p (zfNat m) i z E w r := by
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega m₀) (hFm hk)
  obtain ⟨q₁, hq₁, hqp₁, hqF₁, hqw⟩ := S.exists_fill hp hF hw (m + 1)
  have hf₁ : ∀ k ∈ F, Free e q₁ k := fun k hk ↦ hqF₁ k (.inl hk) (hf k hk) (hFω hk)
  obtain ⟨q₂, hq₂, hqp₂, hqF₂, hql⟩ := S.exists_decide hq₁ hF hl hFm
  have hf₂ : ∀ k ∈ F, Free e q₂ k := fun k hk ↦ hqF₂ k hk (hf₁ k hk)
  let mc := ZFSet.pair (zfNat m) c
  have hmc : mc ∈ rows V := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hc⟩
  let σ := {Φ : Set (ZFSet.{u} × ZFSet.{u}) // Φ.Finite ∧ ∀ y ∈ Φ, y.1 ∈ Cnd V B A e Y ∧
    y.2 ∈ graded V ∧ ZFSet.pair mc y.2 ∈ rel V T ∧ ZFSet.pair y.1 y.2 ∈ D}
  obtain ⟨Φ, -, r, hr, hrq, hrF, hΓ⟩ := S.exists_decided (σ := σ) (p := q₂)
    (Γ := fun Φ s ↦ ∃ y ∈ Φ.val, s ⊆ y.1) (fun Φ s hs _ ↦ by
      obtain ⟨u, hu, hue, a, ha, has, hau⟩ := hT s hs mc hmc
      refine ⟨⟨insert (a, u) Φ.val, Φ.property.1.insert _, ?_⟩,
        fun y hy ↦ Set.mem_insert_of_mem _ hy, a, ha, has, _, Set.mem_insert _ _, fun _ h ↦ h⟩
      rintro y (rfl | hy)
      exacts [⟨ha, hu, hue, hau⟩, Φ.property.2 y hy])
    (fun Φ Φ' s s' ⟨y, hy, h⟩ hle _ hs ↦
      ⟨y, (show Φ.val ⊆ Φ'.val from hle) hy, fun _ h' ↦ h (hs h')⟩) hq₂ (fun _ h ↦ h) hF
    hFm hf₂ ⟨∅, Set.finite_empty, fun _ h ↦ h.elim⟩
  obtain ⟨i₀, hi₀, hfree⟩ := (S.mem_iff.mp hr).2.2.2.2.1
  obtain ⟨z₀, hz₀, hfree⟩ := hfree
  have h0 : (∅ : ZFSet.{u}) ∈ finSets V := mem_finSets.mpr ⟨ZFSet.empty_subset _, by simp⟩
  have hu₀ : Tup (zfNat m) i₀ z₀ ∅ ∈ graded V := mem_graded.mpr ⟨zfNat_mem_omega m, hi₀, hz₀, h0⟩
  obtain ⟨i, hi, z, hz, E, hE, hcE, hj⟩ := exists_join (V := V) (T := T) (m := zfNat m) (c := c)
    S.tower.1 ((Φ.property.1.image Prod.snd).insert (Tup (zfNat m) i₀ z₀ ∅)) (by
      rintro w (rfl | ⟨y, hy, rfl⟩)
      · exact ⟨hu₀, pair_mem_rel.mpr ⟨⟨zfNat_mem_omega m, hc⟩, hu₀, fun _ h ↦ h,
          fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩
      · exact ⟨(Φ.property.2 y hy).2.1, (Φ.property.2 y hy).2.2.1⟩)
  obtain ⟨-, -, hb₀⟩ := hj _ _ _ _ (.inl rfl)
  refine ⟨i, hi, z, hz, E, hE, hcE, r, hr, fun _ h ↦ hqp₁ (hqp₂ (hrq h)), hrF,
    ev_iff.mpr (hql.mono fun k hk hkA hfk ↦ hk hkA (hfk.mono hrq)), fun k hk hzk hkB ↦ ?_,
    fun k hk hkm hkF hkp ↦ ?_, fun v hv hvF ↦ ?_⟩
  · obtain ⟨g, g'⟩ := hb₀ k hk hzk hkB
    exact hfree k hk g g'
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨g1, g0⟩ := hqw (zfNat k) (zfNat_mem_iff.mpr
      (Nat.lt_succ_of_le (zfNat_subset_iff.mp hkm))) hkF hkp
    exact ⟨fun h ↦ (g1 h).mono fun _ h ↦ hqp₂ (hrq h), fun h ↦ (g0 h).mono fun _ h ↦ hqp₂ (hrq h)⟩
  · have hvV := trans (b3FinSubsetsIn_mem omega_mem) hv
    obtain ⟨q, hq, hqr, hqF, hmin⟩ := S.exists_corner hr hF hvV hFm hrF
    obtain ⟨y, hy, hqy⟩ := hΓ q hq hqr hqF
    obtain ⟨hy1, hy2, -, hyD⟩ := Φ.property.2 y hy
    obtain ⟨x', hx', i', hi', z', hz', E', hE', he⟩ := exists_tup hy2
    obtain ⟨g1, g2, g3⟩ := hj x' i' z' E' (.inr ⟨y, hy, he⟩)
    exact ⟨y.1, hy1, y.2, hy2, x', hx', i', hi', z', hz', E', hE', he ▸ isTup hi' hz' hE', hyD, g1,
      g2, g3, fun s hs hsr h ↦ (hmin s hs hsr h).trans hqy⟩

/-- The served graded sets meet all rows. -/
private theorem served_meets (hT : CodeTable V T (Cnd V B A e Y) D) (hp : p ∈ Cnd V B A e Y)
    (hF : F ∈ V) {m₀ : ℕ} (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e p k)
    (hl : l ∈ aleph1In V) :
    Meets (graded V) (rows V) (rel V T) (served V (Cnd V B A e Y) A B e D F l p) := by
  refine ⟨ZFSet.sep_subset, fun mc hmc ↦ ?_⟩
  obtain ⟨m, hm, c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hmV : zfNat.{u} (m + 1) ∈ V := trans omega_mem (zfNat_mem_omega _)
  have key (w : ZFSet.{u}) (hw : w ∈ powersetIn V (zfNat.{u} (m + 1))) :=
    serves_one S hT hp hF hFm hf hl m hc ((mem_powersetIn hmV).mp hw).1
  choose! i hi z hz E hE hcE r hr h using key
  have hfin : {w | w ∈ powersetIn V (zfNat.{u} (m + 1))}.Finite := Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (size_subsets (V := V) (m + 1)))
  obtain ⟨j, hj, y, hy, E', hE', hcE', hjoin⟩ := exists_join (V := V) (T := T) (m := zfNat m)
    (c := c) S.tower.1 (hfin.image fun w ↦ Tup (zfNat m) (i w) (z w) (E w)) (by
      rintro _ ⟨w, hw, rfl⟩
      have hu := mem_graded.mpr ⟨zfNat_mem_omega m, hi w hw, hz w hw, hE w hw⟩
      exact ⟨hu, pair_mem_rel.mpr ⟨⟨zfNat_mem_omega m, hc⟩, hu, fun _ h ↦ h, hcE w hw⟩⟩)
  have hu := mem_graded.mpr ⟨zfNat_mem_omega m, hj, hy, hE'⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hu, _, zfNat_mem_omega m, j, hj, y, hy, E', hE', isTup hj hy hE',
    fun w hw hwm ↦ ?_⟩, pair_mem_rel.mpr ⟨⟨zfNat_mem_omega m, hc⟩, hu, fun _ h ↦ h, hcE'⟩⟩
  have hw' : w ∈ powersetIn V (zfNat.{u} (m + 1)) := by
    refine (mem_powersetIn hmV).mpr ⟨trans (b3FinSubsetsIn_mem omega_mem) hw, fun k hk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp ((finSubsets_omega.mp hw).1 hk)
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp (hwm _ hk)))
  obtain ⟨-, h1, h2⟩ := hjoin _ _ _ _ ⟨w, hw', rfl⟩
  exact ⟨r w, hr w hw', (h w hw').mono h2 h1⟩

/-- **The step for a table with graded sets.** -/
theorem exists_step_table {L n : ZFSet.{u}} (hm : Model V θ N)
    (hT : CodeTable V T (Cnd V B A e Y) D)
    (hH : Hits (graded V) (rows V) (rel V T) (hitSet V T B N (Model.height V N) L) N)
    (hCN : Cnd V B A e Y ∈ N) (hAN : A ∈ N) (hBN : B ∈ N) (heN : e ∈ N) (hSN : rndBinSeqs ∈ N)
    (hDN : D ∈ N) (hn : n ∈ ZFSet.omega) (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (hF : F ∈ V)
    {m₀ : ℕ} (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e p k) (hl : l ∈ aleph1In V) (hlN : l ∈ N) :
    ∃ m : ℕ, ∀ t ∈ V, ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
      (∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ∃ a ∈ N, a ∈ Cnd V B A e Y ∧ s ⊆ a ∧
        ∃ u ∈ graded V, ZFSet.pair a u ∈ D ∧
          ZFSet.pair n u ∈ hitSet V T B N (Model.height V N) L) ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
      ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
        k < m ∧ (Free e p (zfNat k) → Follows e r t (zfNat k)) := by
  have hne : ∃ a, a ∈ N := ⟨p, hpN⟩
  have hωN := hm.omega_mem hpN
  have hnN : ∀ n : ℕ, zfNat.{u} n ∈ N := fun n ↦ hm.countable_subset hωN isCountableIn_omega
    (zfNat_mem_omega n)
  have h1N := hm.aleph1 hpN
  have hfin {v : ZFSet.{u}} (h : v ∈ b3FinSubsetsIn V ZFSet.omega) : v ∈ N :=
    hm.finite_mem hpN (finSubsets_omega.mp h).2 fun k hk ↦
      hm.countable_subset hωN isCountableIn_omega ((finSubsets_omega.mp h).1 hk)
  have hnat {v : ZFSet.{u}} {k : ℕ} (h : v ⊆ zfNat k) : v ∈ b3FinSubsetsIn V ZFSet.omega := by
    refine finSubsets_omega.mpr ⟨fun y hy ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)
      (h hy), Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_ (size_mono h))⟩
    rw [size_zfNat]; exact ENat.natCast_ne_top k
  have hFN := hfin (hnat hFm)
  have hP := TreePoset.model_finSubsets_mem hm hωN
  have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1N
  have hprod {X Y : ZFSet.{u}} (hX : X ∈ N) (hY : Y ∈ N) : ZFSet.prod X Y ∈ N :=
    ProperIteration.prod_mem_submodel hm hX hY
  have hI₂ := hprod hωN hE
  have hI₁ := hprod h1N hI₂
  have hI : graded V ∈ N := hprod hωN hI₁
  have h0 : (∅ : ZFSet.{u}) ∈ N := hnN 0
  have h1 := hnN 1
  have h2 := hnN 2
  have hW : served V (Cnd V B A e Y) A B e D F l p ∈ N := by
    unfold served Serves Corn IsTup Below Follows Ev Free Has
    simp only [ZFSet.subset_def, iff_iff_implies_and_implies]
    exact sep_mem_model hm hI (by bdef hne)
  obtain ⟨u, huW, hnu⟩ := hH _ hW (served_meets S hT hp hF hFm hf hl) n hn
  obtain ⟨hu, x, hx, i, hi, z, hz, E, hE', he, h⟩ := ZFSet.mem_sep.mp huW
  obtain rfl := he.eq
  obtain ⟨-, -, huN, hbelow, -⟩ := pair_mem_hitSet.mp hnu
  obtain ⟨hxN, huN⟩ := hm.unpair huN
  obtain ⟨hiN, huN⟩ := hm.unpair huN
  obtain ⟨hzN, hEN⟩ := hm.unpair huN
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
  refine ⟨x + 1, fun t ht ↦ ?_⟩
  have hts : t ∩ zfNat (x + 1) ⊆ zfNat (x + 1) := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hwF := hnat hts
  have hwN := hfin hwF
  obtain ⟨r, hrN, hr⟩ := hm.pick (sep_mem_model hm hCN
    (R := fun r ↦ Serves V (Cnd V B A e Y) A B e D F l p (zfNat x) i z E (t ∩ zfNat (x + 1)) r) (by
      have hxN := hnN x
      generalize t ∩ zfNat (x + 1) = w at hwN
      unfold Serves Corn IsTup Below Follows Ev Free Has
      simp only [ZFSet.subset_def, iff_iff_implies_and_implies]
      bdef hne)) (by
    obtain ⟨r, hr, h⟩ := h _ hwF fun k hk ↦ by
      obtain ⟨k, hkx, rfl⟩ := mem_zfNat_nat_iff.mp (hts hk)
      exact zfNat_subset_iff.mpr (Nat.le_of_lt_succ hkx)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h⟩⟩)
  obtain ⟨hr, hrp, hrF, hrl, hrB, hrw, hrv⟩ := ZFSet.mem_sep.mp hr
  refine ⟨r, hrN, hr, hrp, hrF, fun s hs hsr hsF ↦ ?_, ev_iff.mp hrl, fun k hkB hkr ↦ ?_⟩
  · have hvF : ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ⊆ F := ZFSet.sep_subset
    have hv := hnat fun k hk ↦ hFm (hvF hk)
    have hvN := hfin hv
    obtain ⟨y, hyN, hy⟩ := hm.pick (sep_mem_model hm hDN (R := fun y ↦ ∃ a ∈ Cnd V B A e Y,
      ∃ u ∈ graded V, y = ZFSet.pair a u ∧ ∃ x' ∈ ZFSet.omega.{u}, ∃ i' ∈ aleph1In V,
        ∃ z' ∈ ZFSet.omega.{u}, ∃ E' ∈ finSets V, IsTup V u x' i' z' E' ∧ zfNat x ⊆ x' ∧ E' ⊆ E ∧
          Below B i z i' z' ∧ ∀ s' ∈ Cnd V B A e Y, s' ⊆ r → (∀ k ∈ F, ¬Free e s' k ∧
            (k ∈ ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F ↔ Has e s' k (zfNat 1))) → s' ⊆ a) (by
        have hxN := hnN x
        generalize ZFSet.sep (fun k ↦ Has e s k (zfNat 1)) F = v at hvN
        unfold IsTup Below Free Has
        simp only [ZFSet.subset_def, iff_iff_implies_and_implies]
        bdef hne)) (by
      obtain ⟨a, ha, u, hu, x', hx', i', hi', z', hz', E', hE', g1, g2, g3⟩ := hrv _ hv hvF
      exact ⟨_, ZFSet.mem_sep.mpr ⟨g2, a, ha, u, hu, rfl, x', hx', i', hi', z', hz', E', hE', g1,
        g3⟩⟩)
    obtain ⟨hyD, a, ha, u, hu, rfl, x', hx', i', hi', z', hz', E', hE', g1, g3, g4, g5, g6⟩ :=
      ZFSet.mem_sep.mp hy
    obtain ⟨haN, huN⟩ := hm.unpair hyN
    obtain rfl := g1.eq
    exact ⟨a, haN, ha, g6 s hs hsr fun k hk ↦ ⟨hsF k hk, ZFSet.mem_sep.trans (and_iff_right hk)⟩,
      _, hu, hyD, hit_slide hnu huN hu g3 g4 g5⟩
  · have hk := zfNat_mem_omega.{u} k
    have hkx : k < x + 1 := by
      by_contra hlt
      obtain ⟨g, g'⟩ := hbelow _ hk (zfNat_subset_iff.mpr (not_lt.mp hlt)) hkB
      exact hkr (hrB _ hk g g')
    refine ⟨hkx, fun hkp ↦ ?_⟩
    obtain ⟨g1, g0⟩ := hrw _ hk (zfNat_subset_iff.mpr (Nat.le_of_lt_succ hkx))
      (fun hkF ↦ hkr (hrF _ hkF)) hkp
    exact ⟨fun h ↦ g1 (ZFSet.mem_inter.mpr ⟨h, zfNat_mem_iff.mpr hkx⟩),
      fun h ↦ g0 fun h' ↦ h (ZFSet.mem_inter.mp h').1⟩

end Step

end TopologyByExample.Forcing.GradedFull
