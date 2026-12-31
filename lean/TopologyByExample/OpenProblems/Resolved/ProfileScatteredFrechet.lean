/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.Theorems.SparseTwin011
import Mathlib.Tactic

/-!
# A pseudocompact scattered space whose Cₚ has no dense Fréchet subspace

The isolated points code countable supports. A maximal almost disjoint
family adds enough limits for pseudocompactness, leaving room for a
discrete third layer indexed by the support coordinates. Hajnal's free
set argument selects independent blocks of this layer on which peaks
of continuous functions obstruct pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileScatteredFrechet

private abbrev A := Set ℝ
private abbrev Y := A × ℕ
private abbrev I := {s : Set Y // s.Countable} × ℝ

private noncomputable def support (i : I) (y : Y) : Bool := by
  classical
  exact decide (y ∈ i.1.val)

private def Good (B : Set I) :=
  B.Countable ∧ B.Infinite ∧ ∀ y, ∃ b, {i ∈ B | support i y ≠ b}.Finite

private def Admissible (M : Set (Set I)) :=
  (∀ B ∈ M, Good B) ∧ M.Pairwise (fun B C ↦ (B ∩ C).Finite)

private theorem maximal : ∃ M, Maximal Admissible M := by
  refine zorn_subset {M : Set (Set I) | Admissible M} ?_
  intro C hC hc
  refine ⟨⋃₀ C, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro B ⟨M, hm, hb⟩
    exact (hC hm).1 B hb
  rintro B ⟨M, hm, hb⟩ D ⟨N, hn, hd⟩ he
  rcases hc.total hm hn with hs | hs
  · exact (hC hn).2 (hs hb) hd he
  exact (hC hm).2 hb (hs hd) he

private noncomputable def family := maximal.choose

private theorem property : Maximal Admissible family := maximal.choose_spec

private theorem good_subset {S : Set I} (hs : S.Infinite) : ∃ B ⊆ S, Good B := by
  classical
  let u (n : ℕ) := (hs.natEmbedding S n).val
  have hu : Injective u := fun _ _ he ↦ (hs.natEmbedding S).injective (Subtype.ext he)
  let T := ⋃ n, (u n).1.val
  have ht : T.Countable := countable_iUnion fun n ↦ (u n).1.property
  have := ht.to_subtype
  let G (n : ℕ) (y : T) := support (u n) y.val
  obtain ⟨g, φ, hφ, hg⟩ := SeqCompactSpace.tendsto_subseq G
  refine ⟨range (u ∘ φ), range_subset_iff.mpr fun n ↦ (hs.natEmbedding S (φ n)).property,
    countable_range _, infinite_range_of_injective (hu.comp hφ.injective), fun y ↦ ?_⟩
  by_cases hy : y ∈ T
  · let z : T := ⟨y, hy⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((tendsto_pi_nhds.mp hg z).eventually
      ((isOpen_discrete {g z}).mem_nhds (mem_singleton (g z))))
    refine ⟨g z, ((finite_lt_nat N).image (u ∘ φ)).subset ?_⟩
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hn (hN n h), rfl⟩
  refine ⟨false, finite_empty.subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact (hn (by simp [support, show y ∉ (u (φ n)).1.val from
    fun h ↦ hy (mem_iUnion.mpr ⟨φ n, h⟩)])).elim

private theorem meets {S : Set I} (hs : S.Infinite) :
    ∃ B : family, (B.val ∩ S).Infinite := by
  obtain ⟨T, hT, ht⟩ := good_subset hs
  by_contra h
  have hfin (B : Set I) (hb : B ∈ family) : (B ∩ T).Finite :=
    (show (B ∩ S).Finite from not_infinite.mp fun hn ↦ h ⟨⟨B, hb⟩, hn⟩).subset
      (inter_subset_inter_right _ hT)
  have hi : Admissible (insert T family) := by
    refine ⟨?_, property.prop.2.insert fun B hb _ ↦ ⟨?_, hfin B hb⟩⟩
    · rintro B (rfl | hB)
      · exact ht
      exact property.prop.1 _ hB
    simpa [inter_comm] using hfin B hb
  have hm : T ∈ family := property.2 hi (subset_insert _ _) (mem_insert _ _)
  exact ht.2.1 (by simpa using hfin T hm)

private abbrev K := I ⊕ (↥family ⊕ Y)

private noncomputable def code (p : K) (q : K) : Bool := by
  classical
  exact match p, q with
  | .inl i, .inl j => decide (i = j)
  | .inl i, .inr (.inl B) => decide (i ∈ B.val)
  | .inl i, .inr (.inr y) => support i y
  | .inr (.inl B), .inr (.inl C) => decide (B = C)
  | .inr (.inl B), .inr (.inr y) => ((property.prop.1 _ B.property).2.2 y).choose
  | .inr (.inr y), .inr (.inr z) => decide (y = z)
  | _, _ => false

private abbrev X := ↥(range code)
private noncomputable def pt (p : K) : X := ⟨code p, mem_range_self _⟩
private noncomputable def cell (i : I) : X := pt (.inl i)
private noncomputable def tip (B : family) : X := pt (.inr (.inl B))
private noncomputable def label (y : Y) : X := pt (.inr (.inr y))

private theorem tends (B : family) :
    Tendsto cell (cofinite ⊓ 𝓟 B.val) (𝓝 (tip B)) := by
  classical
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro k
  refine tendsto_const_nhds.congr' ?_
  rw [EventuallyEq, eventually_inf_principal, eventually_cofinite]
  simp only [not_forall, exists_prop]
  rcases k with i | (C | y)
  · exact (finite_singleton i).subset fun j hj ↦ by simpa [cell, pt, tip, code] using hj.2
  · by_cases h : B = C
    · subst C
      exact finite_empty.subset fun j hj ↦ (hj.2 (by simp [cell, pt, tip, code, hj.1])).elim
    refine (property.prop.2 B.property C.property (mt Subtype.ext h)).subset fun j hj ↦ ?_
    exact ⟨hj.1, by simpa [cell, pt, tip, code, h] using hj.2⟩
  exact (((property.prop.1 _ B.property).2.2 y).choose_spec).subset fun _ hi ↦
    ⟨hi.1, Ne.symm hi.2⟩

private def excluded : K → Set ℝ
  | .inl i => {i.2}
  | .inr (.inl B) => Prod.snd '' B.val
  | .inr (.inr _) => ∅

private theorem tests {y : Y} {U : Set X} (ho : IsOpen U) (hy : label y ∈ U) :
    ∃ F : Set Y, ∃ E : Set ℝ, F.Countable ∧ y ∉ F ∧ E.Countable ∧
      ∀ i : I, y ∈ i.1.val → (∀ z ∈ i.1.val, z ∉ F) → i.2 ∉ E → cell i ∈ U := by
  classical
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hv (label y).val hy
  let f (z : Y) : K := .inr (.inr z)
  have hf : Injective f := fun _ _ h ↦ Sum.inr.inj (Sum.inr.inj h)
  refine ⟨f ⁻¹' (s : Set K) \ {y}, ⋃ k ∈ s, excluded k,
    ((s.finite_toSet.preimage hf.injOn).sdiff).countable, fun h ↦ h.2 rfl,
    s.finite_toSet.countable.biUnion ?_, fun i hi hF hE ↦ hs fun k hk ↦ ?_⟩
  · rintro (i | (B | _)) _
    · exact countable_singleton _
    · exact (property.prop.1 _ B.property).1.image _
    exact countable_empty
  have hn : i.2 ∉ excluded k := fun h ↦ hE (mem_iUnion₂.mpr ⟨k, hk, h⟩)
  suffices (cell i).val k = (label y).val k by
    rw [this]
    exact (hu _ hk).2
  rcases k with j | (B | z)
  · have h : i ≠ j := fun h ↦ hn (congrArg Prod.snd h)
    simp [cell, label, pt, code, h]
  · have h : i ∉ B.val := fun h ↦ hn (mem_image_of_mem _ h)
    simp [cell, label, pt, code, h]
  have hz : z ∈ i.1.val ↔ y = z :=
    ⟨fun h ↦ by_contra fun e ↦ hF z h ⟨hk, Ne.symm e⟩, fun h ↦ h ▸ hi⟩
  simp [cell, label, pt, code, support, hz]

private theorem outside {E : Set ℝ} (he : E.Countable) : ∃ r, r ∉ E := by
  by_contra! h
  exact not_countable_univ (α := ℝ) (he.mono fun x _ ↦ h x)

private theorem dense : DenseRange cell := by
  rintro ⟨_, ⟨i | (B | y), rfl⟩⟩
  · exact subset_closure (mem_range_self (f := cell) i)
  · refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    have he := (tends B).eventually (hu.mem_nhds hx)
    rw [eventually_inf_principal, eventually_cofinite] at he
    obtain ⟨j, hj, hn⟩ := (property.prop.1 _ B.property).2.1.exists_notMem_finite he
    exact ⟨cell j, not_not.mp hn hj, mem_range_self j⟩
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨_, _, _, hf, he, h⟩ := tests (y := y) hu hx
  obtain ⟨r, hr⟩ := outside he
  exact ⟨_, h (⟨{y}, countable_singleton y⟩, r) rfl (by simpa using hf) hr, mem_range_self _⟩

private theorem bounded (f : X → ℝ) (hf : Continuous f) : BddAbove (range f) := by
  by_contra h
  have high (n : ℕ) : ∃ i, (n : ℝ) < f (cell i) := by
    by_contra! hn
    refine h ⟨n, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact dense.induction_on (p := fun x ↦ f x ≤ n) x (isClosed_le hf continuous_const) hn
  choose u hu using high
  have few (b : ℝ) : {i ∈ range u | f (cell i) ≤ b}.Finite := by
    obtain ⟨N, hN⟩ := exists_nat_gt b
    refine ((finite_lt_nat N).image u).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, Nat.cast_lt.mp (((hu n).trans_le hn).trans hN), rfl⟩
  have hinf : (range u).Infinite := by
    intro hu'
    obtain ⟨b, hb⟩ := (hu'.image (f ∘ cell)).bddAbove
    obtain ⟨N, hN⟩ := exists_nat_gt b
    exact (hN.trans (hu N)).not_ge (hb (mem_image_of_mem _ (mem_range_self _)))
  obtain ⟨B, hB⟩ := meets hinf
  have he := (hf.continuousAt.tendsto.comp (tends B)).eventually_lt_const
    (lt_add_one (f (tip B)))
  rw [eventually_inf_principal, eventually_cofinite] at he
  obtain ⟨i, hi, hn⟩ := hB.exists_notMem_finite (he.union (few (f (tip B) + 1)))
  exact hn (.inr ⟨hi.2, (not_not.mp (fun h ↦ hn (.inl h)) hi.1).le⟩)

private theorem pseudocompact : PseudocompactSpace X := by
  constructor
  intro f
  obtain ⟨b, hb⟩ := bounded _ f.continuous.neg
  refine ⟨bounded _ f.continuous, -b, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (hb (mem_range_self x))

private theorem scattered : ScatteredSpace X := by
  classical
  refine ⟨fun S hs ↦ eq_empty_of_forall_notMem ?_⟩
  have step (k : K) (h : pt k ∈ S) : ∃ x ∈ S, x.val k = true ∧ x ≠ pt k := by
    have hc : Continuous (fun x : X ↦ x.val k) := (continuous_apply k).comp continuous_subtypeVal
    have ho : IsOpen {x : X | x.val k = true} := (isOpen_discrete {true}).preimage hc
    have hm : (pt k).val k = true := by rcases k with i | (B | y) <;> simp [pt, code]
    obtain ⟨x, ⟨hx, hx'⟩, hn⟩ := accPt_iff_nhds.mp (hs _ h) _ (ho.mem_nhds hm)
    exact ⟨x, hx', hx, hn⟩
  have h₁ (i : I) : cell i ∉ S := by
    intro h
    obtain ⟨⟨_, ⟨j | (B | y), rfl⟩⟩, _, he, hn⟩ := step (.inl i) h
    · have : j = i := by simpa [code] using he
      exact hn (this ▸ rfl)
    all_goals simp [code] at he
  have h₂ (B : family) : tip B ∉ S := by
    intro h
    obtain ⟨⟨_, ⟨i | (C | y), rfl⟩⟩, hx, he, hn⟩ := step (.inr (.inl B)) h
    · exact h₁ i hx
    · have : C = B := by simpa [code] using he
      exact hn (this ▸ rfl)
    simp [code] at he
  rintro ⟨_, ⟨i | (B | y), rfl⟩⟩ hx
  · exact h₁ i hx
  · exact h₂ B hx
  obtain ⟨⟨_, ⟨i | (C | z), rfl⟩⟩, hw, he, hn⟩ := step (.inr (.inr y)) hx
  · exact h₁ i hw
  · exact h₂ C hw
  have : z = y := by simpa [code] using he
  exact hn (this ▸ rfl)


private theorem free (H : A → Set A) (hc : ∀ a, (H a).Countable) :
    ∃ b : ℕ → A, ∀ m n, m ≠ n → b m ∉ H (b n) := by
  have hA : 𝔠 < #A := by rw [mk_set, mk_real]; exact cantor _
  obtain ⟨B, hB, hf⟩ := Hajnal.regular_free_subset (I := ℝ) H ℵ₀ (Order.succ 𝔠)
    le_rfl (by rw [mk_real]; exact aleph0_lt_continuum) (by rw [mk_real]; exact Order.lt_succ _)
    (isRegular_succ aleph0_le_continuum) (Order.succ_le_of_lt hA)
    (fun a ↦ mk_le_aleph0_iff.mpr (hc a).to_subtype)
  have : Infinite B := infinite_iff.mpr
    (aleph0_le_continuum.trans ((Order.lt_succ _).le.trans_eq hB.symm))
  let b := Infinite.natEmbedding B
  exact ⟨fun n ↦ (b n).val, fun m n h ↦ hf (b n).property (b m).property
    fun he ↦ h (b.injective (Subtype.ext he.symm))⟩

private noncomputable def block (a : A) : Set X := range fun m : ℕ ↦ label (a, m)

private theorem infinite_block (a : A) : (block a).Infinite := by
  classical
  apply infinite_range_of_injective
  intro m n h
  have e := congrArg (fun x : X ↦ x.val (.inr (.inr (a, n)))) h
  simpa [label, pt, code] using e

private theorem common (U : A → ℕ → ℕ → Set X) (ho : ∀ a n j, IsOpen (U a n j))
    (hu : ∀ a n j, (block a ∩ U a n j).Nonempty) :
    ∃ b : ℕ → A, ∀ i j : ℕ → ℕ, Injective i → ∃ x, ∀ k, x ∈ U (b (i k)) (i k) (j k) := by
  have peaks (a : A) (n j : ℕ) : ∃ m, label (a, m) ∈ U a n j := by
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hu a n j
    exact ⟨m, hm⟩
  choose m hm using peaks
  choose F E hf he hc h using fun a n j ↦ tests (ho a n j) (hm a n j)
  let H (a : A) := ⋃ n, ⋃ j, Prod.fst '' F a n j
  obtain ⟨b, hb⟩ := free H fun a ↦ countable_iUnion fun n ↦
    countable_iUnion fun j ↦ (hf a n j).image _
  refine ⟨b, fun i j hi ↦ ?_⟩
  let y (k : ℕ) : Y := (b (i k), m (b (i k)) (i k) (j k))
  obtain ⟨r, hr⟩ := outside (countable_iUnion fun k ↦ hc (b (i k)) (i k) (j k))
  let d : I := (⟨range y, countable_range _⟩, r)
  refine ⟨cell d, fun k ↦ h _ _ _ d (mem_range_self k) ?_
    (fun h' ↦ hr (mem_iUnion.mpr ⟨k, h'⟩))⟩
  rintro _ ⟨l, rfl⟩ hl
  by_cases hlk : l = k
  · subst l
    exact he _ _ _ hl
  exact hb (i l) (i k) (fun he ↦ hlk (hi he)) (mem_iUnion₂.mpr ⟨i k, j k, mem_image_of_mem _ hl⟩)

variable {Z : Type} [TopologicalSpace Z] {D : Set (CpSpace Z)}

local instance : T2Space (CpSpace Z) := by unfold CpSpace; infer_instance

private def peak (f g : D) : Set Z := {x | f.val.val x + 1 < g.val.val x}

private theorem open_peak (f g : D) : IsOpen (peak f g) :=
  isOpen_lt (f.val.property.add continuous_const) g.val.property

variable [T35Space Z]

private theorem frequent (hd : Dense D) (f : D) {S : Set Z} (hs : S.Infinite) :
    Dense {g : D | (S ∩ peak f g).Nonempty} := by
  classical
  have ev (x : Z) : Continuous fun g : CpSpace Z ↦ g.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  let A := {g : CpSpace Z | ∃ x ∈ S, f.val.val x + 1 < g.val x}
  have ho : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    rintro g ⟨x, hx, hg⟩
    exact mem_of_superset ((isOpen_lt continuous_const (ev x)).mem_nhds hg)
      fun h hh ↦ ⟨x, hx, hh⟩
  have ha : Dense A := by
    intro g
    refine mem_closure_iff.mpr fun O hO hg ↦ ?_
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨s, B, hb, huv⟩ := isOpen_pi_iff.mp hu g.val hg
    obtain ⟨x, hx, hnx⟩ := hs.exists_notMem_finite s.finite_toSet
    let v (y : Z) := if y = x then f.val.val y + 2 else g.val y
    obtain ⟨u, he⟩ := PointwiseFunctionSpace.exists_interpolant (s.finite_toSet.insert x) v
    refine ⟨⟨u.toFun, u.toContinuousMap.continuous⟩, huv fun y hy ↦ ?_, x, hx, ?_⟩
    · have hne : y ≠ x := fun e ↦ hnx (e ▸ hy)
      change u.toFun y ∈ B y
      rw [he _ (.inr hy), show v y = g.val y by simp [v, hne]]
      exact (hb y hy).2
    change f.val.val x + 1 < u.toFun x
    rw [he x (mem_insert x _)]
    simp [v]
  intro g
  rw [closure_subtype]
  apply closure_mono (s := D ∩ A) _ ((hd.inter_of_isOpen_right ha ho) g.val)
  exact fun x hx ↦ ⟨⟨x, hx.1⟩, hx.2, rfl⟩

private theorem bad {E : Set (CpSpace X)} (hd : Dense E) [FrechetUrysohnSpace E] :
    False := by
  have : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨x, hx⟩ := hd.nonempty
  let f : E := ⟨x, hx⟩
  obtain ⟨h, hh, hl⟩ := mem_closure_iff_seq_limit.mp (frequent hd f (infinite_block ∅) f)
  choose G hG hT using fun (a : A) (n : ℕ) ↦
    mem_closure_iff_seq_limit.mp (frequent hd f (infinite_block a) (h n))
  obtain ⟨b, hb⟩ := common (fun a n j ↦ peak f (G a n j)) (fun _ _ _ ↦ open_peak _ _) hG
  let g (n : ℕ) := G (b n) n
  have ht (n : ℕ) : Tendsto (g n) atTop (𝓝 (h n)) := hT _ _
  have hne (n j : ℕ) : g n j ≠ f := by
    obtain ⟨z, _, hz⟩ := hG (b n) n j
    change z ∈ peak f (g n j) at hz
    intro he
    rw [he] at hz
    exact (lt_add_one (f.val.val z)).not_ge (show f.val.val z + 1 < f.val.val z from hz).le
  let V := {z : E | ∃ i j, g i j = z}
  have hA : f ∈ closure V := by
    refine isClosed_closure.mem_of_tendsto hl (Eventually.of_forall fun n ↦ ?_)
    exact mem_closure_of_tendsto (ht n) (Eventually.of_forall fun m ↦ ⟨n, m, rfl⟩)
  obtain ⟨u, hu, hul⟩ := mem_closure_iff_seq_limit.mp hA
  choose i j hij using hu
  have hrow (n : ℕ) : ∀ᶠ k in atTop, i k ≠ n := by
    have hf : f ∉ insert (h n) (range (g n)) := by
      rintro (he | ⟨m, he⟩)
      · obtain ⟨x, _, hx⟩ := hh n
        rw [← he] at hx
        exact (lt_add_one (f.val.val x)).not_ge (show f.val.val x + 1 < f.val.val x from hx).le
      exact hne _ _ he
    have ho := (ht n).isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hf
    filter_upwards [hul.eventually ho] with k hk he
    exact hk (.inr ⟨j k, he ▸ hij k⟩)
  have hi : Tendsto i atTop atTop := by
    refine tendsto_atTop.mpr fun N ↦ ?_
    filter_upwards [(eventually_all_finset (Finset.range N)).mpr fun n _ ↦ hrow n] with m hm
    exact le_of_not_gt fun hh ↦ hm _ (Finset.mem_range.mpr hh) rfl
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop hi
  obtain ⟨z, hz⟩ := hb (i ∘ φ) (j ∘ φ) hm.injective
  have hc : Continuous fun q : E ↦ q.val.val z :=
    (continuous_apply z).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  obtain ⟨k, hk⟩ := ((hc.continuousAt.tendsto.comp (hul.comp hφ.tendsto_atTop)).eventually_lt_const
    (lt_add_one (f.val.val z))).exists
  have he := hz k
  change z ∈ peak f (g (i (φ k)) (j (φ k))) at he
  rw [hij] at he
  exact hk.not_ge (show f.val.val z + 1 < (u (φ k)).val.val z from he).le

/-- The three layers give a pseudocompact scattered counterexample. -/
public theorem op3179 : ¬ QagtPartQ3.TkachukPseudocompactScatteredCpDenseFrechet := by
  intro h
  obtain ⟨_, hd, _⟩ := h X inferInstance pseudocompact scattered
  exact bad hd

/-- Dropping pseudocompactness leaves the same obstruction. -/
public theorem op3180 : ¬ QagtPartQ3.TkachukScatteredCpDenseFrechet :=
  fun h ↦ op3179 (fun X _ hX _ ↦ h X hX)

assert_standard_axioms op3179
assert_standard_axioms op3180

end TopologyByExample.OpenProblems.Resolved.ProfileScatteredFrechet
