import React from 'react';
import { Text, View, StyleSheet } from 'react-native';

export default function App() {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>مرحباً بك في Solo Leveling</Text>
      <Text style={styles.subtitle}>تطبيق التدريب  إصدار MVP</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#0b0f17',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 20
  },
  title: {
    color: '#ffd166',
    fontSize: 22,
    marginBottom: 8,
    textAlign: 'center'
  },
  subtitle: {
    color: '#e6eef8',
    fontSize: 16,
    textAlign: 'center'
  }
});
