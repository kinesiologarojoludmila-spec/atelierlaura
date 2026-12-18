import { initializeApp, getApps, getApp } from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-app.js';
import { getAuth } from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-auth.js';
import { getFirestore } from 'https://www.gstatic.com/firebasejs/10.12.2/firebase-firestore.js';

const firebaseConfig = {
  apiKey: 'AIzaSyDgBlvXHYBPwCJbMVd6gNaujHZ0Rrcan8U',
  authDomain: 'atelierlaura-a43e3.firebaseapp.com',
  projectId: 'atelierlaura-a43e3',
  storageBucket: 'atelierlaura-a43e3.firebasestorage.app',
  messagingSenderId: '1048123456789',
  appId: '1:1048123456789:web:a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1v2w3x4y5z6'
};

const app = getApps().length ? getApp() : initializeApp(firebaseConfig);

export const auth = getAuth(app);
export const db = getFirestore(app);
export default app;