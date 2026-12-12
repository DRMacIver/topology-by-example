/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.LevelTopology
public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.Coding
public import TopologyByExample.OpenProblems.Solutions.CompleteErdos.BooleanModel

/-!
# A Boolean model of complete Erdős space

Number the unused coordinates afresh after each reciprocal level. The resulting
finite subsets of the natural numbers are independent and can be put in separate
rows of a Boolean matrix. The transformation preserves the squared norm and both
directions are continuous because the finite levels stabilize under norm convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Filter Function Topology
namespace TopologyByExample.OpenProblems.Solutions.ErdosCoding

open ErdosLevels

private def row (k : ℕ) : ℕ ↪ ℕ :=
  ⟨Nat.pair k, fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2⟩

private theorem row_apply (k i : ℕ) : row k i = Nat.pair k i := rfl

private def pack (s : Levels) : Levels := fun k ↦ (s k).map (row k)

private def unpack (s : Levels) : Levels := fun k ↦ (s k).image (fun n ↦ (Nat.unpair n).2)

private theorem unpack_pack (s : Levels) : unpack (pack s) = s := by
  funext k
  ext i
  simp [unpack, pack, row_apply, Nat.unpair_pair]

private theorem pack_disjoint (s : Levels) : Pairwise fun i j ↦ Disjoint (pack s i) (pack s j) := by
  intro i j hij
  apply Finset.disjoint_left.mpr
  intro n hn hn'
  obtain ⟨a, _, rfl⟩ := Finset.mem_map.mp hn
  obtain ⟨b, _, hb⟩ := Finset.mem_map.mp hn'
  exact hij (Nat.pair_eq_pair.mp hb).1.symm

private theorem card_encode (s : Levels) (h : Pairwise fun i j ↦ Disjoint (s i) (s j)) (n : ℕ) :
    (encode s n).card = (s n).card := by
  rw [← card_decode, decode_encode s h]

private theorem amp_eq (n : ℕ) : BooleanErdosModel.amplitude n = weight (Nat.unpair n).1 := by
  simp [BooleanErdosModel.amplitude, weight]

private def forget (b : BooleanErdosModel) : CompleteErdos :=
  ⟨b.val, fun n ↦ (b.property n).imp_right fun h ↦ ⟨_, (h.trans (amp_eq n)).symm⟩⟩

private theorem row_of_mem (b : BooleanErdosModel) {k n : ℕ} (h : n ∈ level (forget b) k) :
    (Nat.unpair n).1 = k := by
  have he := (mem_level _ _ _).mp h
  change b.val n = weight k at he
  rcases b.property n with hz | ha
  · exact ((weight_pos k).ne' (he.symm.trans hz)).elim
  · exact weight_strictAnti.injective ((amp_eq n).symm.trans (ha.symm.trans he))

private theorem pack_unpack (b : BooleanErdosModel) :
    pack (unpack (level (forget b))) = level (forget b) := by
  funext k
  ext n
  constructor
  · intro hn
    obtain ⟨i, hi, rfl⟩ := Finset.mem_map.mp hn
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hi
    simpa only [row, Function.Embedding.coeFn_mk, ← row_of_mem b hm, Nat.pair_unpair] using hm
  · intro hn
    apply Finset.mem_map.mpr
    refine ⟨(Nat.unpair n).2, Finset.mem_image_of_mem _ hn, ?_⟩
    change Nat.pair k _ = n
    rw [← row_of_mem b hn, Nat.pair_unpair]

private def forwardLevels (x : CompleteErdos) := pack (encode (level x))

private theorem forward_card (x : CompleteErdos) (k : ℕ) :
    (forwardLevels x k).card = (level x k).card :=
  (Finset.card_map _).trans (card_encode _ (level_disjoint x) _)

private def packedPoint (x : CompleteErdos) : CompleteErdos :=
  realize (forwardLevels x) (pack_disjoint _) ((summable_energy x).congr
    fun k ↦ by simp [energy, forward_card])

private theorem level_packed (x : CompleteErdos) : level (packedPoint x) = forwardLevels x :=
  level_realize ..

private def forward (x : CompleteErdos) : BooleanErdosModel :=
  ⟨(packedPoint x).val, fun n ↦ by
    rcases (packedPoint x).property n with h | ⟨k, hk⟩
    · exact Or.inl h
    · right
      have hm := (mem_level (packedPoint x) k n).mpr hk.symm
      rw [level_packed] at hm
      obtain ⟨i, _, hi⟩ := Finset.mem_map.mp hm
      have he : (Nat.unpair n).1 = k := by
        rw [← hi]
        exact congrArg Prod.fst (Nat.unpair_pair k i)
      exact hk.symm.trans (by rw [amp_eq, he]; rfl)⟩

private def backLevels (b : BooleanErdosModel) := decode (unpack (level (forget b)))

private theorem back_card (b : BooleanErdosModel) (k : ℕ) :
    (backLevels b k).card = (level (forget b) k).card := by
  rw [backLevels, card_decode, ← congrFun (pack_unpack b) k]
  exact (Finset.card_map _).symm

private def back (b : BooleanErdosModel) : CompleteErdos :=
  realize (backLevels b) (decode_disjoint _) ((summable_energy (forget b)).congr
    fun k ↦ by simp [energy, back_card])

private theorem level_back (b : BooleanErdosModel) : level (back b) = backLevels b :=
  level_realize ..

private theorem forget_forward (x : CompleteErdos) : forget (forward x) = packedPoint x := rfl

private theorem realizes_norm {x y : CompleteErdos} (h : ∀ k, (level y k).card = (level x k).card) :
    ‖y.val‖ = ‖x.val‖ := by
  have he : ‖y.val‖ ^ 2 = ‖x.val‖ ^ 2 := by
    rw [norm_sq_eq, norm_sq_eq]
    exact tsum_congr fun k ↦ by simp [energy, h]
  nlinarith [norm_nonneg y.val, norm_nonneg x.val]

private theorem tendsto_relabel {ι : Type*} {l : Filter ι} {u v : ι → CompleteErdos}
    {x y : CompleteErdos} (hu : Tendsto u l (𝓝 x))
    (hs : ∀ k, ∀ᶠ j in l, level (v j) k = level y k)
    (he : ∀ j k, (level (v j) k).card = (level (u j) k).card)
    (he' : ∀ k, (level y k).card = (level x k).card) : Tendsto v l (𝓝 y) := by
  apply tendsto_subtype_rng.mpr
  apply CompleteErdos.tendsto_of_coordinates_and_norm _ y.val (coord_of_levels hs)
  have hn : Tendsto (fun j ↦ ‖(u j).val‖) l (𝓝 ‖x.val‖) :=
    (tendsto_subtype_rng.mp hu).norm
  simpa only [realizes_norm (he _), realizes_norm he'] using hn

private theorem continuous_forward : Continuous forward := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun z ↦ (packedPoint z).val) (𝓝 x) (𝓝 (packedPoint x).val)
  apply continuous_subtypeVal.continuousAt.tendsto.comp
  apply tendsto_relabel (u := id) (x := x) tendsto_id
  · intro k
    have h := (eventually_encode_decode (eventually_level x) k).1
    filter_upwards [h] with j hj
    simp only [level_packed, forwardLevels, pack, hj]
  · intro j k
    rw [level_packed]
    exact forward_card j k
  · intro k
    rw [level_packed]
    exact forward_card x k

private theorem continuous_back : Continuous back := by
  apply continuous_iff_continuousAt.mpr
  intro b
  have hc : Continuous forget := continuous_subtypeVal.subtype_mk _
  apply tendsto_relabel (hc.tendsto b)
  · intro k
    have h (i : ℕ) : ∀ᶠ j in 𝓝 b, unpack (level (forget j)) i = unpack (level (forget b)) i :=
      ((hc.tendsto b).eventually (eventually_level _ i)).mono fun j hj ↦ by simp only [unpack, hj]
    simpa only [level_back, backLevels] using (eventually_encode_decode h k).2
  · intro j k
    rw [level_back]
    exact back_card j k
  · intro k
    rw [level_back]
    exact back_card b k

/-- The reciprocal-coordinate model is homeomorphic to the weighted Boolean sequence space. -/
def homeomorph : CompleteErdos ≃ₜ BooleanErdosModel where
  toFun := forward
  invFun := back
  left_inv x := level_injective (by
    simp only [level_back, backLevels, forget_forward, level_packed, forwardLevels,
      unpack_pack, decode_encode _ (level_disjoint x)])
  right_inv b := by
    apply Subtype.ext
    exact congrArg (fun z : CompleteErdos ↦ z.val) (level_injective
      (a₁ := forget (forward (back b))) (a₂ := forget b)
      (by simp only [forget_forward, level_packed, forwardLevels, level_back, backLevels,
            encode_decode, pack_unpack]))
  continuous_toFun := continuous_forward
  continuous_invFun := continuous_back

end TopologyByExample.OpenProblems.Solutions.ErdosCoding
